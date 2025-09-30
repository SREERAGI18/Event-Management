import 'package:event_management/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di/service_locator.dart';
import '../../network/repository/event_session_repository.dart';
import 'bloc/event_session_bloc.dart';
import 'bloc/event_session_event.dart';
import 'bloc/event_session_state.dart';

class EventSessionScreen extends StatelessWidget {
  const EventSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
      EventSessionBloc(sl<EventSessionRepository>())..add(FetchEventSessions()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Event Sessions"),
        ),
        body: BlocBuilder<EventSessionBloc, EventSessionState>(
          builder: (context, state) {
            if (state is EventSessionLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is EventSessionLoaded) {
              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: state.sessions.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final session = state.sessions[index];
                  final status = session.getStatus();

                  return Container(
                    decoration: BoxDecoration(
                      color: status.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: status.color, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      title: Text(
                        "Session ${session.eventSessionId}",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            "Date: ${session.eventSessionDate.toLocal().toString().split(' ')[0]}",
                          ),
                          Text("Time: ${session.sessionTime.trim()}"),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: status.color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              status.label,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12),
                            ),
                          )
                        ],
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  );
                },
              );
            } else if (state is EventSessionError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return const Center(child: Text("No Data"));
          },
        ),
      ),
    );
  }
}