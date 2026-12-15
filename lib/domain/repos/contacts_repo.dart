// Package imports:
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import '../../data/models/platform/platform_models.dart';
import 'permissions_repo.dart';

@lazySingleton
class ContactsRepo {
  ContactsRepo(this._permissions);

  final PermissionsRepo _permissions;

  // Returns null when the contacts permission is denied
  Future<List<ContactEntry>?> fetchAll() async {
    if (!await _permissions.ensureContacts()) return null;
    final contacts = await FlutterContacts.getContacts(withProperties: true);
    return [
      for (final contact in contacts)
        for (final phone in contact.phones)
          ContactEntry(
            name: contact.displayName,
            number: phone.number.replaceAll(RegExp(r'[^0-9+]'), ''),
          ),
    ]..sort((first, second) => first.name.toLowerCase().compareTo(second.name.toLowerCase()));
  }

  Future<void> openPermissionSettings() => _permissions.openSettings();
}
