import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _prefKey = 'avatarPath';
  File? _photo;

  @override
  void initState() {
    super.initState();
    _restore();
  }

  Future<void> _restore() async {
    final prefs = context.read<SharedPreferencesAsync>();
    final path = await prefs.getString(_prefKey);
    if (path == null) return;
    final f = File(path);
    if (!await f.exists()) return;
    if (!mounted) return;
    setState(() => _photo = f);
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _pick(ImageSource source) async {
    final prefs = context.read<SharedPreferencesAsync>();
    final picked = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1024,
      imageQuality: 85,
    );
    if (picked == null) return; // Cancel
    final dir = await getApplicationDocumentsDirectory();
    final dest = File(p.join(dir.path, 'avatar.jpg'));
    await FileImage(dest).evict(); // same path, new bytes
    final saved = await File(picked.path).copy(dest.path);
    await prefs.setString(_prefKey, saved.path);
    if (!mounted) return;
    setState(() => _photo = saved);
  }

  Future<void> _takePhoto() async {
    // Asked at the moment of the tap, never in initState.
    final status = await Permission.camera.request();
    if (!mounted) return;
    switch (status) {
      case PermissionStatus.granted:
      case PermissionStatus.limited:
      case PermissionStatus.provisional:
        await _pick(ImageSource.camera);
      case PermissionStatus.denied:
        _snack('The camera is needed to take a profile photo. '
            'You can still choose one from the gallery.');
      case PermissionStatus.restricted:
        _snack('The camera is restricted on this device. '
            'Choose a photo from the gallery instead.');
      case PermissionStatus.permanentlyDenied:
        await _showSettingsDialog();
    }
  }

  Future<void> _showSettingsDialog() async {
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Camera access is off'),
        content: const Text(
          'To take a photo, allow the camera in the app settings. '
          'You can always choose a photo from the gallery instead.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Open settings'),
          ),
        ],
      ),
    );
    if (go ?? false) {
      await openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final photo = _photo;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 64,
              backgroundImage: photo == null ? null : FileImage(photo),
              child: photo == null
                  ? const Text('U', style: TextStyle(fontSize: 48))
                  : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.photo_library),
              label: const Text('Choose photo'),
              onPressed: () => _pick(ImageSource.gallery),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.photo_camera),
              label: const Text('Take photo'),
              onPressed: _takePhoto,
            ),
          ],
        ),
      ),
    );
  }
}
