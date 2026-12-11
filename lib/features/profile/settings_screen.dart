import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import 'settings_model.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _busy = false;

  static const filters = [
    'All discoveries',
    'Want to visit',
    'Discovered',
    'Planning',
    'Visited',
  ];

  Future<void> _pickPhoto(ImageSource source) async {
    if (_busy) return;

    final settings = context.read<SettingsModel>();

    setState(() => _busy = true);

    try {
      if (source == ImageSource.camera) {
        final status = await Permission.camera.request();

        if (!mounted) return;

        if (!status.isGranted) {
          if (status.isPermanentlyDenied || status.isRestricted) {
            await _permissionDialog();
          } else {
            _message('Camera permission was denied.');
          }
          return;
        }
      }

      final photo = await ImagePicker().pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1200,
      );

      if (photo == null || !mounted) return;

      final directory = await getApplicationDocumentsDirectory();

      final file = await File(photo.path).copy(
        '${directory.path}/avatar_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      final previous = settings.avatarPath;

      await settings.setAvatarPath(file.path);

      if (previous != null && previous != file.path) {
        final old = File(previous);
        if (await old.exists()) await old.delete();
      }

      if (mounted) _message('Profile photo updated.');
    } on Exception {
      if (mounted) _message('Could not update profile photo.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _permissionDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Camera access'),
        content: const Text('Allow camera access in your device settings.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Open settings'),
          ),
        ],
      ),
    );

    if (confirmed == true) await openAppSettings();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _photoSection(settings),
          const SizedBox(height: 32),
          Text('Appearance', style: Theme.of(context).textTheme.titleLarge),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark mode'),
            value: settings.darkMode,
            onChanged: settings.setDarkMode,
          ),
          const Divider(),
          const SizedBox(height: 20),
          Text('Preferences', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: filters.contains(settings.defaultFilter)
                ? settings.defaultFilter
                : filters.first,
            decoration: const InputDecoration(
              labelText: 'Default collection filter',
            ),
            items: filters.map((filter) {
              return DropdownMenuItem(value: filter, child: Text(filter));
            }).toList(),
            onChanged: (value) async {
              if (value != null) {
                await settings.setDefaultFilter(value);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _photoSection(SettingsModel settings) {
    final path = settings.avatarPath;

    return Column(
      children: [
        CircleAvatar(
          radius: 56,
          foregroundImage: path == null ? null : FileImage(File(path)),
          child: const Icon(Icons.person_outline, size: 48),
        ),
        const SizedBox(height: 16),
        if (_busy)
          const CircularProgressIndicator()
        else
          Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: () => _pickPhoto(ImageSource.gallery),
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Gallery'),
              ),
              OutlinedButton.icon(
                onPressed: () => _pickPhoto(ImageSource.camera),
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Camera'),
              ),
              if (path != null)
                TextButton(
                  onPressed: () async {
                    await settings.setAvatarPath(null);
                    final file = File(path);
                    if (await file.exists()) await file.delete();
                  },
                  child: const Text('Remove photo'),
                ),
            ],
          ),
      ],
    );
  }
}
