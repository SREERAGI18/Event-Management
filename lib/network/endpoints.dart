class Endpoints {
  static const String baseUrl = "https://www.kuwaiterp.com/ERPMobileAPI/api";

  static String getEventSessions(int eventId, int userId) =>
      "$baseUrl/event/GetAllBookedEventSessionList/$userId/$eventId";
}
