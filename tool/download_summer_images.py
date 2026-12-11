import ssl
import certifi
import json
import time
import re
import urllib.request
import urllib.error
import urllib.parse
from pathlib import Path

context = ssl.create_default_context(cafile=certifi.where())

headers = {
    "User-Agent": "Wonderwall/1.0 (KBTU educational project)"
}

folder = Path("assets/images")
folder.mkdir(parents=True, exist_ok=True)

places = json.loads(
    Path("assets/data/summer_places.json").read_text()
)

source_file = Path("docs/image_sources.json")
sources = json.loads(source_file.read_text()) if source_file.exists() else {}


def request(url):
    for attempt in range(3):
        try:
            time.sleep(1.5)
            req = urllib.request.Request(
                url,
                headers=headers
            )
            return urllib.request.urlopen(
                req,
                timeout=30,
                context=context
            )

        except urllib.error.HTTPError as error:
            if error.code not in (429, 500, 502, 503, 504):
                raise

            if attempt == 2:
                raise

            retry = error.headers.get("Retry-After", "")
            delay = max(10, int(retry)) if retry.isdigit() else 15 * (attempt + 1)

            print(
                f"HTTP {error.code}. Retrying in {delay}s...",
                flush=True
            )

            time.sleep(delay)

def api(host, params):
    url = host + "/w/api.php?" + urllib.parse.urlencode(params)
    with request(url) as response:
        return json.load(response)

for index, place in enumerate(places):
    title = place["title"]
    key = f"summer_{index:02d}"
    target = folder / f"{key}.jpg"

    if target.exists() and key in sources:
        print("Already downloaded:", title)
        continue

    try:
        data = api("https://en.wikipedia.org", {
            "action": "query",
            "titles": title,
            "prop": "pageimages|info",
            "pithumbsize": 800,
            "pilicense": "free",
            "inprop": "url",
            "format": "json",
            "formatversion": 2,
            "redirects": 1
        })

        page = data["query"]["pages"][0]
        image_url = page["thumbnail"]["source"]
        filename = page["pageimage"]

        info = api("https://commons.wikimedia.org", {
            "action": "query",
            "titles": "File:" + filename,
            "prop": "imageinfo",
            "iiprop": "url|extmetadata",
            "format": "json",
            "formatversion": 2
        })

        image_info = info["query"]["pages"][0]["imageinfo"][0]
        meta = image_info.get("extmetadata", {})

        def field(name):
            return meta.get(name, {}).get("value", "")

        license_name = field("LicenseShortName")

        if not license_name:
            raise ValueError("License information unavailable")

        with request(image_url) as response:
            if not response.headers.get("Content-Type", "").startswith("image/"):
                raise ValueError("Response is not an image")
            target.write_bytes(response.read())

        sources[key] = {
            "title": title,
            "canonical_title": page["title"],
            "image": image_url,
            "article": page.get("fullurl"),
            "file": filename,
            "source": image_info.get("descriptionurl"),
            "license": license_name,
            "license_url": field("LicenseUrl"),
            "artist": field("Artist"),
            "credit": field("Credit")
        }

        source_file.write_text(
            json.dumps(sources, indent=2, ensure_ascii=False)
        )

        print(f"{index + 1}/48 Downloaded: {title}", flush=True)

    except Exception as error:
        print(f"{index + 1}/48 Skipped: {title}: {error}", flush=True)

    time.sleep(0.5)

print("Summer photos:", len(list(folder.glob("summer_*.jpg"))))
