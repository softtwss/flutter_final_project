import 'package:flutter/material.dart';

class WonderImage extends StatelessWidget {
  const WonderImage({
    super.key,
    required this.title,
    this.url,
    this.fit = BoxFit.cover,
  });

  final String title;
  final String? url;
  final BoxFit fit;

  static const summerAssets = {
    "calanque d'en-vau": 'summer_09',
    "calanque d'en vau": 'summer_09',
    "calanque d’en-vau": 'summer_09',
    "kelingking beach": 'summer_13',
    "pink beach (komodo)": 'summer_14',
    "benagil cave": 'summer_15',
    "sete cidades": 'summer_24',
    "kolsai lakes": 'summer_28',
    "tumpak sewu": 'summer_29',
    "my son": 'summer_46',
    "flores island (azores)": 'summer_00',
    "raja ampat islands": 'summer_01',
    "socotra": 'summer_02',
    "palawan": 'summer_03',
    "nusa penida": 'summer_04',
    "laurisilva of madeira": 'summer_16',
    "madeira evergreen forests": 'summer_16',
    "lake kaindy": 'summer_17',
    "hallerbos": 'summer_18',
    "yakushima": 'summer_19',
    "lord howe island": 'summer_05',
    "isle of skye": 'summer_06',
    "lofoten": 'summer_07',
    "cala goloritzé": 'summer_08',
    "navagio beach": 'summer_10',
    "praia da marinha": 'summer_11',
    "anse source d'argent": 'summer_12',
    "daintree rainforest": 'summer_20',
    "jiuzhaigou": 'summer_21',
    "crooked forest": 'summer_22',
    "monteverde cloud forest reserve": 'summer_23',
    "plitvice lakes national park": 'summer_25',
    "krka national park": 'summer_26',
    "lake bohinj": 'summer_27',
    "kuang si falls": 'summer_30',
    "mount roraima": 'summer_31',
    "lake hillier": 'summer_32',
    "salar de uyuni": 'summer_33',
    "pamukkale": 'summer_34',
    "waitomo glowworm caves": 'summer_35',
    "waitomo glowworm cave": 'summer_35',
    "antelope canyon": 'summer_36',
    "zhangye national geopark": 'summer_37',
    "ha long bay": 'summer_38',
    "hạ long bay": 'summer_38',
    "giant's causeway": 'summer_39',
    "petra": 'summer_40',
    "cappadocia": 'summer_41',
    "ta prohm": 'summer_42',
    "sigiriya": 'summer_43',
    "nan madol": 'summer_44',
    "banaue rice terraces": 'summer_45',
    "meteora": 'summer_47',
  };

  static const assets = {
    'socotra': 'socotra',
    'lake hillier': 'lake_hillier',
    'salar de uyuni': 'salar_de_uyuni',
    'pamukkale': 'pamukkale',
    'petra': 'petra',
    'cappadocia': 'cappadocia',
    'waitomo glowworm caves': 'waitomo',
    'antelope canyon': 'antelope_canyon',
    'ha long bay': 'ha_long_bay',
  };

  @override
  Widget build(BuildContext context) {
    final normalized = title.toLowerCase().trim();
    final key = summerAssets[normalized] ?? assets[normalized];

    if (key != null) {
      return Image.asset(
        'assets/images/$key.jpg',
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, _, _) => _network(context),
      );
    }

    return _network(context);
  }

  Widget _network(BuildContext context) {
    final source = url;

    if (source == null || source.isEmpty) {
      return _placeholder(context);
    }

    return Image.network(
      source,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, _, _) => _placeholder(context),
    );
  }

  Widget _placeholder(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: const Center(child: Icon(Icons.landscape_outlined, size: 64)),
    );
  }
}
