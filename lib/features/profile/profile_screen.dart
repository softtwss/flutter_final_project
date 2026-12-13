import 'package:flutter/foundation.dart';

import '../../core/widgets/wonder_image.dart';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../auth/auth_model.dart';
import '../collection/collection_model.dart';
import 'settings_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();
    final collection = context.watch<CollectionModel>();
    final avatar = settings.avatarPath;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('EXPLORER PROFILE', style: TextStyle(letterSpacing: 3)),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: const SizedBox(
              height: 200,
              child: WonderImage(title: 'Lofoten'),
            ),
          ),
          const SizedBox(height: 24),
          CircleAvatar(
            radius: 52,
            foregroundImage: avatar == null || kIsWeb
                ? null
                : FileImage(File(avatar)),
            child: const Icon(Icons.person_outline, size: 48),
          ),
          const SizedBox(height: 16),
          Text(
            'Curious Explorer',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const Text(
            'Collect moments, not things.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              _stat(
                context,
                'Saved',
                collection.totalCount,
                Icons.bookmark_outline,
              ),
              const SizedBox(width: 8),
              _stat(
                context,
                'Planning',
                collection.planningCount,
                Icons.calendar_month_outlined,
              ),
              const SizedBox(width: 8),
              _stat(context, 'Visited', collection.visitedCount, Icons.public),
            ],
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.auto_stories_outlined),
              title: const Text('Travel Journal'),
              subtitle: const Text('Your stories and memories'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.journal),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.insights_outlined),
              title: const Text('Explorer Insights'),
              subtitle: const Text('Your world in numbers'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.insights),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.public),
              title: const Text('Explorer Passport'),
              subtitle: const Text('Your adventures and achievements'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.passport),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Settings'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About Wonderwall'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, AppRoutes.about),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign out'),
            onTap: () => _signOut(context),
          ),
        ],
      ),
    );
  }

  Widget _stat(BuildContext context, String label, int count, IconData icon) {
    return Expanded(
      child: Card(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 4),
          child: Column(
            children: [
              Icon(icon, size: 24),
              const SizedBox(height: 10),
              Text('$count', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text(label, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('Your discoveries will remain in your collection.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<AuthModel>().signOut();
    }
  }
}
