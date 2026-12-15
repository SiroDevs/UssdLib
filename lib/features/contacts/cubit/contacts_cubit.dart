// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../core/di/injection.dart';
import '../../../data/models/platform/platform_models.dart';
import '../../../domain/repos/contacts_repo.dart';

enum ContactsStatus { loading, ready, denied }

class ContactsState {
  const ContactsState({
    this.status = ContactsStatus.loading,
    this.all = const [],
    this.query = '',
  });

  final ContactsStatus status;
  final List<ContactEntry> all;
  final String query;

  List<ContactEntry> get visible {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return all;
    return all
        .where((entry) => entry.name.toLowerCase().contains(needle) || entry.number.contains(needle))
        .toList();
  }

  ContactsState copyWith({ContactsStatus? status, List<ContactEntry>? all, String? query}) {
    return ContactsState(
      status: status ?? this.status,
      all: all ?? this.all,
      query: query ?? this.query,
    );
  }
}

// Loads device contacts and filters them by search text
class ContactsCubit extends Cubit<ContactsState> {
  ContactsCubit() : super(const ContactsState());

  final _repo = getIt<ContactsRepo>();

  Future<void> load() async {
    final contacts = await _repo.fetchAll();
    if (isClosed) return;
    if (contacts == null) {
      emit(state.copyWith(status: ContactsStatus.denied));
      return;
    }
    emit(state.copyWith(status: ContactsStatus.ready, all: contacts));
  }

  void search(String query) => emit(state.copyWith(query: query));

  Future<void> openPermissionSettings() => _repo.openPermissionSettings();
}
