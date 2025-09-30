

import 'package:equatable/equatable.dart';

abstract class EventSessionEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchEventSessions extends EventSessionEvent {}
