part of 'history_cubit.dart';

class HistoryState {
  const HistoryState({this.loading = true, this.entries = const []});

  final bool loading;
  final List<UssdHistory> entries;
}
