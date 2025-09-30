import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../network/network_client.dart';
import '../network/network_config.dart';
import '../network/repository/event_session_repository.dart';

final sl = GetIt.instance;

Future<void> setupDependencies() async {
  // Dio
  sl.registerLazySingleton<Dio>(() => NetworkConfig.getDio());

  // Network Client
  sl.registerLazySingleton<NetworkClient>(() => NetworkClient(sl()));

  // Repositories
  sl.registerLazySingleton<EventSessionRepository>(() => EventSessionRepository(sl()));
}
