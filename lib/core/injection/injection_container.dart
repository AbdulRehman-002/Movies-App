import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:movies/core/network/network_helper.dart';
import 'package:movies/core/network/repository.dart';
import 'package:movies/core/routing/app_router.dart';
import 'package:movies/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:movies/features/movie_details/presentation/bloc/movie_detail_bloc.dart';
import 'package:movies/features/watch/data/datasources/genre_remote_data_source.dart';
import 'package:movies/features/watch/data/datasources/watch_remote_data_source.dart';
import 'package:movies/features/watch/data/repositories/genre_repository_impl.dart';
import 'package:movies/features/watch/data/repositories/watch_repository_impl.dart';
import 'package:movies/features/watch/domain/repositories/genre_repository.dart';
import 'package:movies/features/watch/domain/repositories/watch_repository.dart';
import 'package:movies/features/watch/domain/usecases/get_genres_usecase.dart';
import 'package:movies/features/watch/domain/usecases/get_upcoming_movies_usecase.dart';
import 'package:movies/features/watch/presentation/bloc/watch_bloc.dart';

/// Service locator instance
final sl = GetIt.instance;

/// Initializes dependency injection container
///
/// Registers all dependencies in the correct order:
/// 1. External dependencies (SharedPreferences)
/// 2. Core dependencies (ApiClient, CacheService)
/// 3. Data sources
/// 4. Repositories
/// 5. Use cases
/// 6. BLoCs
Future<void> init() async {
  // External
  // final sharedPreferences = await SharedPrefService.init();
  // Register SharedPreferences instance in GetIt for dependency injection
  // sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Core
  sl.registerLazySingleton(() => NetworkHelper());
  sl.registerLazySingleton<GoRouter>(() => AppRouter.createRouter());

  // Data sources
  sl.registerLazySingleton<WatchRemoteDataSource>(
    () => WatchRemoteDataSourceImpl(repository: Repository.instance),
  );
  sl.registerLazySingleton<GenreRemoteDataSource>(
    () => GenreRemoteDataSourceImpl(repository: Repository.instance),
  );

  // Repositories
  sl.registerLazySingleton<WatchRepository>(
    () => WatchRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<GenreRepository>(
    () => GenreRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetUpcomingMoviesUseCase(sl()));
  sl.registerLazySingleton(() => GetGenresUseCase(sl()));

  // Blocs
  sl.registerFactory(() => DashboardBloc());
  sl.registerFactory(() => WatchBloc(
        getUpcomingMoviesUseCase: sl(),
        getGenresUseCase: sl(),
        repository: Repository.instance,
      ));
  sl.registerFactory(() => MovieDetailBloc(
        getGenresUseCase: sl(),
        repository: Repository.instance,
      ));
}
