
import 'package:flutter/material.dart';

import '../screens/event_session/model/event_session.dart';
import 'enum_classes.dart';

extension SessionStatusColor on SessionStatus {
  Color get color {
    switch (this) {
      case SessionStatus.available:
        return Colors.lightBlue.shade200;
      case SessionStatus.bookedToday:
      case SessionStatus.bookedFuture:
        return Colors.blue.shade900; // Dark Blue
      case SessionStatus.bookedPast:
        return Colors.green; // Green
      case SessionStatus.canceled:
        return Colors.red; // Red
      case SessionStatus.notAttended:
        return Colors.yellow.shade700; // Yellow
    }
  }

  String get label {
    switch (this) {
      case SessionStatus.available:
        return "Available";
      case SessionStatus.bookedToday:
        return "Booked (Today)";
      case SessionStatus.bookedFuture:
        return "Booked (Future)";
      case SessionStatus.bookedPast:
        return "Attended (Past)";
      case SessionStatus.canceled:
        return "Canceled";
      case SessionStatus.notAttended:
        return "Not Attended";
    }
  }
}

extension EventSessionStatus on EventSession {
  SessionStatus getStatus() {
    final now = DateTime.now();
    final sessionDate = DateTime(eventSessionDate.year, eventSessionDate.month, eventSessionDate.day);
    final today = DateTime(now.year, now.month, now.day);

    // Highest priority → canceled
    if (isCanceled) {
      return SessionStatus.canceled;
    }

    // Past sessions
    if (sessionDate.isBefore(today)) {
      if (isNotAttended) {
        return SessionStatus.notAttended; // Yellow
      }
      if (isBooked) {
        return SessionStatus.bookedPast; // Green
      }
      return SessionStatus.available; // fallback
    }

    // Today’s sessions
    if (sessionDate.isAtSameMomentAs(today)) {
      if (isBooked) {
        return SessionStatus.bookedToday; // Dark Blue
      }
      return SessionStatus.available; // Light Blue
    }

    // Future sessions
    if (sessionDate.isAfter(today)) {
      if (isBooked) {
        return SessionStatus.bookedFuture; // Dark Blue
      }
      return SessionStatus.available; // Light Blue
    }

    // Fallback
    return SessionStatus.available;
  }
}