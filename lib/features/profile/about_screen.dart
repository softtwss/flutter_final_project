import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/env.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Icon(
            Icons.explore_outlined,
            size: 84,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 20),
          const Text(
            'WONDERWALL',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              letterSpacing: 3,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'The world is full of wonders.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          const Text(
            'Wonderwall is an educational exploration app '
            'that helps curious people discover extraordinary '
            'places and build their personal collections.',
            style: TextStyle(height: 1.6),
          ),
          const SizedBox(height: 24),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              final info = snapshot.data;

              return ListTile(
                title: const Text('App version'),
                subtitle: Text(
                  info == null
                      ? 'Unavailable'
                      : '${info.version}+${info.buildNumber}',
                ),
              );
            },
          ),
          const ListTile(title: Text('Environment'), subtitle: Text(Env.name)),
          const ListTile(
            title: Text('Data mode'),
            subtitle: Text(Env.useFakes ? 'Fake' : 'Real API'),
          ),
          const ListTile(
            title: Text('Catalogue API'),
            subtitle: Text(Env.catalogueHost),
          ),
          const ListTile(
            title: Text('Collection API'),
            subtitle: Text(Env.collectionHost),
          ),
          const Divider(),
          ListTile(
            title: const Text('Open-source licenses'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showLicensePage(
              context: context,
              applicationName: 'Wonderwall',
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'KBTU • Mobile Development • 2026',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
