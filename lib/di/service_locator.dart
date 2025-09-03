import 'package:sport_app/repository/leaderboard_repository.dart';
import 'package:sport_app/repository/leaderboard_repositorya_interface.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();

  final Map<Type, Object> _services = {};

  void registerSingleton<T>(T service) {
    _services[T] = service as Object;
  }

  T get<T>() {
    final service = _services[T];
    if (service == null) {
      throw Exception('Service of type $T not registered');
    }
    return service as T;
  }
}

void setupServiceLocator() {
  final serviceLocator = ServiceLocator();
  serviceLocator.registerSingleton<LeaderboardRepositoryInterface>(
    LeaderboardRepository(),
  );
}