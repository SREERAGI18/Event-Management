import '../../../utils/enum_classes.dart';

class EventSession {
  final int eventSessionId;
  final DateTime eventSessionDate;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final bool isAvailable;
  final bool isBooked;
  final bool isCanceled;
  final bool isNotAttended;
  final String sessionTime;
  final int contractId;

  EventSession({
    required this.eventSessionId,
    required this.eventSessionDate,
    required this.startDateTime,
    required this.endDateTime,
    required this.isAvailable,
    required this.isBooked,
    required this.isCanceled,
    required this.isNotAttended,
    required this.sessionTime,
    required this.contractId,
  });

  factory EventSession.fromJson(Map<String, dynamic> json) {
    return EventSession(
      eventSessionId: json['EventSessionId'] ?? 0,
      eventSessionDate: DateTime.parse(json['EventSessionDate']),
      startDateTime: DateTime.parse(json['StartDateTime']),
      endDateTime: DateTime.parse(json['EndDateTime']),
      isAvailable: json['IsAvailable'] == 1,
      isBooked: json['IsBooked'] == 1,
      isCanceled: json['IsCanceled'] == 1,
      isNotAttended: json['IsNotAttended'] == 1,
      sessionTime: json['SessionTime'] ?? "",
      contractId: json['ContractID'] ?? 0,
    );
  }
}
