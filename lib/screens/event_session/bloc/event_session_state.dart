import 'package:equatable/equatable.dart';
import '../model/event_session.dart';

abstract class EventSessionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class EventSessionInitial extends EventSessionState {}

class EventSessionLoading extends EventSessionState {}

class EventSessionLoaded extends EventSessionState {
  final List<EventSession> sessions;
  EventSessionLoaded(this.sessions);

  @override
  List<Object?> get props => [sessions];
}

class EventSessionError extends EventSessionState {
  final String message;
  EventSessionError(this.message);

  @override
  List<Object?> get props => [message];
}
