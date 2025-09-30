

import '../../screens/event_session/model/event_session.dart';
import '../endpoints.dart';
import '../network_client.dart';
import '../network_result.dart';

class EventSessionRepository {
  final NetworkClient client;

  EventSessionRepository(this.client);

  Future<NetworkResult<List<EventSession>>> fetchSessions({
    required int eventId,
    required int userId
  }) async {
    return client.get<List<EventSession>>(
      Endpoints.getEventSessions(eventId, userId),
      converter: (data) {
        final List sessions = data["Data"];
        return sessions.map((e) => EventSession.fromJson(e)).toList();
      },
    );
  }
}