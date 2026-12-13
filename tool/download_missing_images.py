import ssl
import certifi
import json
import time
import urllib.request
import urllib.parse
import urllib.error
from pathlib import Path

context = ssl.create_default_context(cafile=certifi.where())

headers = {
    "User-Agent": (
        "Wonderwall/1.0 (KBTU educational project; "
        "https://github.com/softtwss/flutter_final_project)"
    )
}

folder = Path("assets/images")
source_file = Path("docs/image_sources.json")

places = json.loads(
    Path("assets/data/summer_places.json").read_text()
)

sources = json.loads(source_file.read_text())

queries = {
    9: "Calanque En Vau France",
    13: "Kelingking Beach Nusa Penida",
    14: "Pink Beach Komodo Indonesia",
    15: "Benagil cave Algarve",
    24: "Sete Cidades lake Azores",
    28: "Kolsai lake Kazakhstan",
    29: "Tumpak Sewu waterfall",
    46: "My Son sanctuary Vietnam",
}

def request(url):
    for attempt in range(3):
        try:
            time.sleep(2)
            req = urllib.request.Request(
                url, headers=headers
            )

            return urllib.request.urlopen(
                req,
                timeout=40,
                context=context,
            )

        except urllib.error.HTTPError as error:
            if error.code not in (
                429, 500, 502, 503, 504
            ) or attempt == 2:
                raise

            retry = error.headers.get("Retry-After", "")
            delay = (
                max(15, int(retry))
                if retry.isdigit()
                else 20 * (attempt + 1)
            )

            print(
                f"HTTP {error.code}. Waiting {delay}s...",
                flush=True,
            )

            time.sleep(delay)

def api(params):
    url = (
        "https://commons.wikimedia.org/w/api.php?"
        + urllib.parse.urlencode(params)
    )

    with request(url) as response:
        return json.load(response)

for index, query in queries.items():
    key = f"summer_{index:02d}"
    target = folder / f"{key}.jpg"
    title = places[index]["title"]

    if target.exists() and key in sources:
        print("Already downloaded:", title)
        continue

    try:
        data = api({
            "action": "query",
            "generator": "search",
            "gsrsearch": query + " filetype:bitmap",
            "gsrnamespace": 6,
            "gsrlimit": 12,
            "prop": "imageinfo",
            "iiprop": "url|extmetadata|mime|size",
            "iiurlwidth": 900,
            "format": "json",
            "formatversion": 2,
        })

        pages = data.get("query", {}).get("pages", [])
        pages.sort(key=lambda p: p.get("index", 999))

        downloaded = False

        for page in pages:
            infos = page.get("imageinfo", [])

            if not infos:
                continue

            info = infos[0]
            meta = info.get("extmetadata", {})

            def field(name):
                return meta.get(name, {}).get("value", "")

            license_name = field("LicenseShortName")

            allowed = (
                license_name.startswith("CC BY ")
                or license_name.startswith("CC BY-SA ")
                or license_name in (
                    "CC0", "Public domain", "PDM"
                )
            )

            if not allowed:
                continue

            if info.get("mime") != "image/jpeg":
                continue

            if info.get("width", 0) < 800:
                continue

            image_url = info.get("thumburl") or info.get("url")

            if not image_url:
                continue

            with request(image_url) as response:
                content = response.read()

            if not content.startswith(b"\xff\xd8"):
                continue

            target.write_bytes(content)

            sources[key] = {
                "title": title,
                "canonical_title": title,
                "image": image_url,
                "article": (
                    "https://en.wikipedia.org/wiki/"
                    + urllib.parse.quote(title.replace(" ", "_"))
                ),
                "file": page["title"].removeprefix("File:"),
                "source": info.get("descriptionurl"),
                "license": license_name,
                "license_url": field("LicenseUrl"),
                "artist": field("Artist"),
                "credit": field("Credit"),
                "verified_location": False,
            }

            source_file.write_text(
                json.dumps(
                    sources,
                    indent=2,
                    ensure_ascii=False,
                )
            )

            print(
                f"Downloaded: {title}",
                f"\nFile: {page['title']}",
                f"\nLicense: {license_name}\n",
                flush=True,
            )

            downloaded = True
            break

        if not downloaded:
            print("No suitable image:", title)

    except Exception as error:
        print(f"Skipped {title}: {error}", flush=True)

print(
    "Total summer photos:",
    len(list(folder.glob("summer_*.jpg")))
)
