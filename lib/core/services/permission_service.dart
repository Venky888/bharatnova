import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {

  static Future<void> requestPermissions(BuildContext context) async {

    ///  LOCATION PERMISSION
    var locationStatus = await Permission.location.request();

    if (locationStatus.isDenied) {
      _showSnack(context, "Location permission is required");
    }

    if (locationStatus.isPermanentlyDenied) {
      _showSettingsDialog(
        context,
        "Location Permission",
        "Please enable location permission from settings",
      );
    }

    ///  NOTIFICATION PERMISSION
    var notificationStatus = await Permission.notification.request();

    if (notificationStatus.isDenied) {
      _showSnack(context, "Notification permission denied");
    }

    if (notificationStatus.isPermanentlyDenied) {
      _showSettingsDialog(
        context,
        "Notification Permission",
        "Please enable notifications from settings",
      );
    }
  }

  ///  Snackbar
  static void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  ///  Dialog → Open Settings
  static void _showSettingsDialog(
      BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              openAppSettings();
              Navigator.pop(context);
            },
            child: const Text("Open Settings"),
          ),
        ],
      ),
    );
  }
}