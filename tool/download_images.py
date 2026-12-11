import ssl
import certifi
import json
import urllib.request
import urllib.parse
from pathlib import Path

places = {
    "socotra": "Socotra",
    "lake_hillier": "Lake Hillier",
    "salar_de_uyuni": "Salar de Uyuni",
    "pamukkale": "Pamukkale",
    "petra": "Petra",
    "cappadocia": "Cappadocia",
    "waitomo": "Waitomo Glowworm Caves",
    "antelope_canyon": "Antelope Canyon",
    "ha_long_bay": "Ha Long Bay",
}

headers = {
    "User-Agent": "Wonderwall/1.0 educational Flutter project"
}

context = ssl.create_default_context(cafile=certifi.where())

folder = Path("assets/images")
folder.mkdir(parents=True, exist_ok=True)

sources = {}

for key, title in places.items():
    try:
        params = urllib.parse.urlencode({
            "action": "query",
            "titles": title,
            "prop": "pageimages|info",
            "pithumbsize": 1000,
            "inprop": "url",
            "format": "json",
            "formatversion": 2,
            "redirects": 1,
        })

        url = "https://en.wikipedia.org/w/api.php?" + params

        request = urllib.request.Request(url, headers=headers)

        with urllib.request.urlopen(request, timeout=30, context=context) as response:
            data = json.load(response)

        page = data["query"]["pages"][0]
        image_url = page["thumbnail"]["source"]

        request = urllib.request.Request(
            image_url,
            headers=headers,
        )

        with urllib.request.urlopen(request, timeout=30, context=context) as response:
            image = response.read()

        (folder / f"{key}.jpg").write_bytes(image)

        sources[key] = {
            "title": title,
            "image": image_url,
            "article": page.get("fullurl"),
            "file": page.get("pageimage"),
        }

        print("Downloaded:", title)

    except Exception as error:
        print("Failed:", title, error)

Path("docs").mkdir(exist_ok=True)

Path("docs/image_sources.json").write_text(
    json.dumps(sources, indent=2, ensure_ascii=False)
)

print("Total downloaded:", len(sources))
