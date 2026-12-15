part of 'ussd_codes_cubit.dart';

enum CodesStatus { loading, loaded }

enum CodesFeedback { none, duplicate, defaultsRestored }

class UssdCodesState {
  const UssdCodesState({
    this.status = CodesStatus.loading,
    this.codes = const [],
    this.feedback = CodesFeedback.none,
    this.feedbackVersion = 0,
  });

  final CodesStatus status;
  final List<UssdCode> codes;
  final CodesFeedback feedback;
  final int feedbackVersion;

  List<UssdCode> get favorites => codes.where((code) => code.isFavorite).toList();

  UssdCodesState copyWith({
    CodesStatus? status,
    List<UssdCode>? codes,
    CodesFeedback? feedback,
    int? feedbackVersion,
  }) {
    return UssdCodesState(
      status: status ?? this.status,
      codes: codes ?? this.codes,
      feedback: feedback ?? this.feedback,
      feedbackVersion: feedbackVersion ?? this.feedbackVersion,
    );
  }
}
