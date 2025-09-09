import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_constants.dart';

class DeeplinkService {
  static Future<void> openDeeplink(String type, BuildContext context) async {
    final urls = AppConstants.deepLinks[type];
    if (urls == null || urls.isEmpty) return;

    final url = urls.first;

    try {
      // Try to launch the deeplink
      await _launchURL(url);
    } catch (e) {
      // Show fallback dialog
      _showDeeplinkDialog(context, type, url);
    }
  }

  static Future<void> _launchURL(String url) async {
    // In a real app, you'd use url_launcher package
    // For now, we'll simulate the action
    await Future.delayed(Duration(milliseconds: 500));
    throw Exception('Demo mode - deeplink simulation');
  }

  static void _showDeeplinkDialog(
      BuildContext context, String type, String url) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Open ${_getAppName(type)}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('This would open ${_getAppName(type)} in a real app.'),
            SizedBox(height: 12),
            Text('Deeplink: $url',
                style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: url));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Deeplink copied to clipboard')),
              );
            },
            child: Text('Copy Link'),
          ),
        ],
      ),
    );
  }

  static String _getAppName(String type) {
    switch (type) {
      case 'cab':
        return 'Cab Booking App';
      case 'food':
        return 'Food Delivery App';
      case 'payment':
        return 'UPI Payment App';
      default:
        return 'External App';
    }
  }

  static Future<void> makeCall(String number) async {
    // In real app, use url_launcher to make calls
    // tel:$number
    print('Making call to: $number');
  }

  static Future<void> shareLocation() async {
    // In real app, get location and share
    print('Sharing current location');
  }
}
