// Package imports:
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';

@lazySingleton
class PermissionsRepo {
  Future<bool> ensureDialing() async => (await Permission.phone.request()).isGranted;

  Future<bool> ensureContacts() async => (await Permission.contacts.request()).isGranted;

  Future<void> openSettings() async {
    await openAppSettings();
  }
}
