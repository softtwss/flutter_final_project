from pathlib import Path
import json

data = """
Flores Island (Azores)|Portugal|Lost Islands|Green valleys, waterfalls and Atlantic cliffs.
Raja Ampat Islands|Indonesia|Lost Islands|Turquoise lagoons surrounded by tropical islands.
Socotra|Yemen|Lost Islands|An isolated island with extraordinary dragon blood trees.
Palawan|Philippines|Lost Islands|Hidden lagoons and limestone cliffs.
Nusa Penida|Indonesia|Lost Islands|Wild beaches and dramatic coastal landscapes.
Lord Howe Island|Australia|Lost Islands|A remote island with mountains and coral reefs.
Isle of Skye|Scotland|Lost Islands|Mysterious mountains and rugged coastlines.
Lofoten|Norway|Lost Islands|Green mountains rising above the Arctic sea.
Cala Goloritzé|Italy|Secret Shores|Crystal-clear Mediterranean waters beneath limestone cliffs.
Calanque d'En-Vau|France|Secret Shores|A hidden Mediterranean cove with turquoise waters, white limestone cliffs and fragrant pine forests.
Navagio Beach|Greece|Secret Shores|A secluded beach surrounded by towering cliffs.
Praia da Marinha|Portugal|Secret Shores|Golden cliffs and natural sea arches.
Anse Source d'Argent|Seychelles|Secret Shores|Granite rocks and beautiful tropical waters.
Kelingking Beach|Indonesia|Secret Shores|A spectacular cliff above turquoise waters.
Pink Beach (Komodo)|Indonesia|Secret Shores|A beach with naturally pink sand.
Benagil Cave|Portugal|Secret Shores|A sea cave illuminated by natural sunlight.
Laurisilva of Madeira|Portugal|Enchanted Forests|An ancient evergreen forest.
Lake Kaindy|Kazakhstan|Enchanted Forests|A mysterious submerged forest in the mountains.
Hallerbos|Belgium|Enchanted Forests|A woodland famous for its spring bluebells.
Yakushima|Japan|Enchanted Forests|Ancient cedar trees and moss-covered landscapes.
Daintree Rainforest|Australia|Enchanted Forests|Tropical rainforest meeting the ocean.
Jiuzhaigou|China|Enchanted Forests|Colorful lakes surrounded by mountain forests.
Crooked Forest|Poland|Enchanted Forests|A mysterious grove of unusually curved trees.
Monteverde Cloud Forest Reserve|Costa Rica|Enchanted Forests|A lush forest hidden among clouds.
Sete Cidades|Portugal|Wild Escapes|Volcanic landscapes and beautiful crater lakes.
Plitvice Lakes National Park|Croatia|Wild Escapes|Turquoise lakes connected by waterfalls.
Krka National Park|Croatia|Wild Escapes|Green landscapes and cascading waterfalls.
Lake Bohinj|Slovenia|Wild Escapes|A peaceful alpine lake surrounded by mountains.
Kolsai Lakes|Kazakhstan|Wild Escapes|Mountain lakes surrounded by evergreen forests.
Tumpak Sewu|Indonesia|Wild Escapes|A spectacular waterfall surrounded by tropical greenery.
Kuang Si Falls|Laos|Wild Escapes|Turquoise pools hidden in a tropical forest.
Mount Roraima|Venezuela|Wild Escapes|A mysterious tabletop mountain above the clouds.
Lake Hillier|Australia|Nature's Secrets|A remarkable naturally pink lake.
Salar de Uyuni|Bolivia|Nature's Secrets|A vast salt flat with mirror-like reflections.
Pamukkale|Türkiye|Nature's Secrets|White mineral terraces and thermal waters.
Waitomo Glowworm Caves|New Zealand|Nature's Secrets|Underground caves illuminated by glowworms.
Antelope Canyon|USA|Nature's Secrets|Sculpted sandstone walls shaped by water.
Zhangye National Geopark|China|Nature's Secrets|Mountains with colorful geological layers.
Ha Long Bay|Vietnam|Nature's Secrets|Limestone islands rising from emerald waters.
Giant's Causeway|Northern Ireland|Nature's Secrets|Natural columns of volcanic basalt.
Petra|Jordan|Forgotten Worlds|An ancient city carved into sandstone cliffs.
Cappadocia|Türkiye|Forgotten Worlds|Extraordinary rock formations and underground cities.
Ta Prohm|Cambodia|Forgotten Worlds|Ancient temple ruins embraced by giant tree roots.
Sigiriya|Sri Lanka|Forgotten Worlds|An ancient fortress above tropical forests.
Nan Madol|Micronesia|Forgotten Worlds|Mysterious ruins built across artificial islets.
Banaue Rice Terraces|Philippines|Forgotten Worlds|Historic terraces carved into green mountains.
My Son|Vietnam|Forgotten Worlds|Ancient temples surrounded by green hills.
Meteora|Greece|Forgotten Worlds|Historic monasteries standing above dramatic cliffs.
"""

places = []

for line in data.strip().splitlines():
    title, country, category, description = line.split("|")
    places.append({
        "title": title,
        "country": country,
        "category": category,
        "description": description
    })

Path("assets/data").mkdir(parents=True, exist_ok=True)

Path("assets/data/summer_places.json").write_text(
    json.dumps(places, indent=2, ensure_ascii=False)
)

def dart(value):
    return json.dumps(value, ensure_ascii=False).replace("$", "\\$")

rows = []

for place in places:
    rows.append(
        "    SummerPlace("
        + ", ".join(dart(place[k]) for k in
                    ["title", "country", "category", "description"])
        + "),"
    )

code = """
class SummerPlace {
  const SummerPlace(
    this.title,
    this.country,
    this.category,
    this.description,
  );

  final String title;
  final String country;
  final String category;
  final String description;

  static const categories = [
    "All",
    "Secret Shores",
    "Enchanted Forests",
    "Lost Islands",
    "Wild Escapes",
    "Forgotten Worlds",
    "Nature's Secrets",
  ];

  static const all = [
""" + "\n".join(rows) + """
  ];

  static SummerPlace? find(String title) {
    for (final place in all) {
      if (place.title.toLowerCase() == title.toLowerCase()) {
        return place;
      }
    }
    return null;
  }
}
"""

Path("lib/features/catalogue/summer_place.dart").write_text(code)

print(f"Summer catalogue created: {len(places)} places")
