import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../network/repository/event_session_repository.dart';
import 'event_session_event.dart';
import 'event_session_state.dart';

class EventSessionBloc extends Bloc<EventSessionEvent, EventSessionState> {
  final EventSessionRepository repository;

  EventSessionBloc(this.repository) : super(EventSessionInitial()) {
    on<FetchEventSessions>((event, emit) async {
      emit(EventSessionLoading());
      try {
        final sessions = await repository.fetchSessions(
          userId: 78,
          eventId: 79835
        );
        emit(EventSessionLoaded(sessions.data ?? []));
      } catch (e) {
        emit(EventSessionError(e.toString()));
      }
    });
  }
}
