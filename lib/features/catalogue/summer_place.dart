class SummerPlace {
  const SummerPlace(this.title, this.country, this.category, this.description);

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
    SummerPlace(
      "Flores Island (Azores)",
      "Portugal",
      "Lost Islands",
      "Green valleys, waterfalls and Atlantic cliffs.",
    ),
    SummerPlace(
      "Raja Ampat Islands",
      "Indonesia",
      "Lost Islands",
      "Turquoise lagoons surrounded by tropical islands.",
    ),
    SummerPlace(
      "Socotra",
      "Yemen",
      "Lost Islands",
      "An isolated island with extraordinary dragon blood trees.",
    ),
    SummerPlace(
      "Palawan",
      "Philippines",
      "Lost Islands",
      "Hidden lagoons and limestone cliffs.",
    ),
    SummerPlace(
      "Nusa Penida",
      "Indonesia",
      "Lost Islands",
      "Wild beaches and dramatic coastal landscapes.",
    ),
    SummerPlace(
      "Lord Howe Island",
      "Australia",
      "Lost Islands",
      "A remote island with mountains and coral reefs.",
    ),
    SummerPlace(
      "Isle of Skye",
      "Scotland",
      "Lost Islands",
      "Mysterious mountains and rugged coastlines.",
    ),
    SummerPlace(
      "Lofoten",
      "Norway",
      "Lost Islands",
      "Green mountains rising above the Arctic sea.",
    ),
    SummerPlace(
      "Cala Goloritzé",
      "Italy",
      "Secret Shores",
      "Crystal-clear Mediterranean waters beneath limestone cliffs.",
    ),
    SummerPlace(
      "Calanque d'En-Vau",
      "France",
      "Secret Shores",
      "A hidden Mediterranean cove with turquoise waters, white limestone cliffs and fragrant pine forests.",
    ),
    SummerPlace(
      "Navagio Beach",
      "Greece",
      "Secret Shores",
      "A secluded beach surrounded by towering cliffs.",
    ),
    SummerPlace(
      "Praia da Marinha",
      "Portugal",
      "Secret Shores",
      "Golden cliffs and natural sea arches.",
    ),
    SummerPlace(
      "Anse Source d'Argent",
      "Seychelles",
      "Secret Shores",
      "Granite rocks and beautiful tropical waters.",
    ),
    SummerPlace(
      "Kelingking Beach",
      "Indonesia",
      "Secret Shores",
      "A spectacular cliff above turquoise waters.",
    ),
    SummerPlace(
      "Pink Beach (Komodo)",
      "Indonesia",
      "Secret Shores",
      "A beach with naturally pink sand.",
    ),
    SummerPlace(
      "Benagil Cave",
      "Portugal",
      "Secret Shores",
      "A sea cave illuminated by natural sunlight.",
    ),
    SummerPlace(
      "Laurisilva of Madeira",
      "Portugal",
      "Enchanted Forests",
      "An ancient evergreen forest.",
    ),
    SummerPlace(
      "Lake Kaindy",
      "Kazakhstan",
      "Enchanted Forests",
      "A mysterious submerged forest in the mountains.",
    ),
    SummerPlace(
      "Hallerbos",
      "Belgium",
      "Enchanted Forests",
      "A woodland famous for its spring bluebells.",
    ),
    SummerPlace(
      "Yakushima",
      "Japan",
      "Enchanted Forests",
      "Ancient cedar trees and moss-covered landscapes.",
    ),
    SummerPlace(
      "Daintree Rainforest",
      "Australia",
      "Enchanted Forests",
      "Tropical rainforest meeting the ocean.",
    ),
    SummerPlace(
      "Jiuzhaigou",
      "China",
      "Enchanted Forests",
      "Colorful lakes surrounded by mountain forests.",
    ),
    SummerPlace(
      "Crooked Forest",
      "Poland",
      "Enchanted Forests",
      "A mysterious grove of unusually curved trees.",
    ),
    SummerPlace(
      "Monteverde Cloud Forest Reserve",
      "Costa Rica",
      "Enchanted Forests",
      "A lush forest hidden among clouds.",
    ),
    SummerPlace(
      "Sete Cidades",
      "Portugal",
      "Wild Escapes",
      "Volcanic landscapes and beautiful crater lakes.",
    ),
    SummerPlace(
      "Plitvice Lakes National Park",
      "Croatia",
      "Wild Escapes",
      "Turquoise lakes connected by waterfalls.",
    ),
    SummerPlace(
      "Krka National Park",
      "Croatia",
      "Wild Escapes",
      "Green landscapes and cascading waterfalls.",
    ),
    SummerPlace(
      "Lake Bohinj",
      "Slovenia",
      "Wild Escapes",
      "A peaceful alpine lake surrounded by mountains.",
    ),
    SummerPlace(
      "Kolsai Lakes",
      "Kazakhstan",
      "Wild Escapes",
      "Mountain lakes surrounded by evergreen forests.",
    ),
    SummerPlace(
      "Tumpak Sewu",
      "Indonesia",
      "Wild Escapes",
      "A spectacular waterfall surrounded by tropical greenery.",
    ),
    SummerPlace(
      "Kuang Si Falls",
      "Laos",
      "Wild Escapes",
      "Turquoise pools hidden in a tropical forest.",
    ),
    SummerPlace(
      "Mount Roraima",
      "Venezuela",
      "Wild Escapes",
      "A mysterious tabletop mountain above the clouds.",
    ),
    SummerPlace(
      "Lake Hillier",
      "Australia",
      "Nature's Secrets",
      "A remarkable naturally pink lake.",
    ),
    SummerPlace(
      "Salar de Uyuni",
      "Bolivia",
      "Nature's Secrets",
      "A vast salt flat with mirror-like reflections.",
    ),
    SummerPlace(
      "Pamukkale",
      "Türkiye",
      "Nature's Secrets",
      "White mineral terraces and thermal waters.",
    ),
    SummerPlace(
      "Waitomo Glowworm Caves",
      "New Zealand",
      "Nature's Secrets",
      "Underground caves illuminated by glowworms.",
    ),
    SummerPlace(
      "Antelope Canyon",
      "USA",
      "Nature's Secrets",
      "Sculpted sandstone walls shaped by water.",
    ),
    SummerPlace(
      "Zhangye National Geopark",
      "China",
      "Nature's Secrets",
      "Mountains with colorful geological layers.",
    ),
    SummerPlace(
      "Ha Long Bay",
      "Vietnam",
      "Nature's Secrets",
      "Limestone islands rising from emerald waters.",
    ),
    SummerPlace(
      "Giant's Causeway",
      "Northern Ireland",
      "Nature's Secrets",
      "Natural columns of volcanic basalt.",
    ),
    SummerPlace(
      "Petra",
      "Jordan",
      "Forgotten Worlds",
      "An ancient city carved into sandstone cliffs.",
    ),
    SummerPlace(
      "Cappadocia",
      "Türkiye",
      "Forgotten Worlds",
      "Extraordinary rock formations and underground cities.",
    ),
    SummerPlace(
      "Ta Prohm",
      "Cambodia",
      "Forgotten Worlds",
      "Ancient temple ruins embraced by giant tree roots.",
    ),
    SummerPlace(
      "Sigiriya",
      "Sri Lanka",
      "Forgotten Worlds",
      "An ancient fortress above tropical forests.",
    ),
    SummerPlace(
      "Nan Madol",
      "Micronesia",
      "Forgotten Worlds",
      "Mysterious ruins built across artificial islets.",
    ),
    SummerPlace(
      "Banaue Rice Terraces",
      "Philippines",
      "Forgotten Worlds",
      "Historic terraces carved into green mountains.",
    ),
    SummerPlace(
      "My Son",
      "Vietnam",
      "Forgotten Worlds",
      "Ancient temples surrounded by green hills.",
    ),
    SummerPlace(
      "Meteora",
      "Greece",
      "Forgotten Worlds",
      "Historic monasteries standing above dramatic cliffs.",
    ),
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
