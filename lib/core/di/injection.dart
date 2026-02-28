import 'package:alerts_cv/core/network/alerts/alerts_base.dart';
import 'package:alerts_cv/core/network/alerts/dio/alerts_dio.dart';
import 'package:alerts_cv/core/network/news_api/dio/news_api_dio.dart';
import 'package:alerts_cv/core/network/news_api/news_api_base.dart';
import 'package:alerts_cv/features/alerts/data/repositories/alerts_repository_impl.dart';
import 'package:alerts_cv/features/alerts/domain/repositories/alerts_repository.dart';
import 'package:alerts_cv/features/alerts/presentation/bloc/alerts_bloc.dart';
import 'package:alerts_cv/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:alerts_cv/features/auth/data/services/auth_service.dart';
import 'package:alerts_cv/features/auth/domain/repositories/auth_repository.dart';
import 'package:alerts_cv/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:alerts_cv/features/map/data/repositories/map_repository_impl.dart';
import 'package:alerts_cv/features/map/domain/repositories/map_repository.dart';
import 'package:alerts_cv/features/map/presentation/cubit/map_cubit.dart';
import 'package:alerts_cv/features/news/data/data_source/top_news_data_source.dart';
import 'package:alerts_cv/features/news/data/repository/news_repository.dart';
import 'package:alerts_cv/features/news/presentation/cubit/news_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart'; // Не забудь імпорт!
// Імпорти твоїх класів Alerts...

final sl = GetIt.instance;

Future<void> init() async {
  _registerExternalDependencies();
  _registerServices();
  _registerDataSources();
  _registerRepositories();
  _registerBlocs();
}

void _registerExternalDependencies() {
  sl.registerLazySingleton<Dio>(
    () => Dio(BaseOptions(baseUrl: 'https://api.alerts.in.ua/')),
    instanceName: 'alertsDio',
  );
  sl.registerLazySingleton<Dio>(
    () => Dio(BaseOptions(baseUrl: 'https://newsapi.org')),
    instanceName: 'newsDio',
  );
}
void _registerServices() {
  sl.registerLazySingleton<AuthService>(() => AuthService());
  sl.registerLazySingleton<AlertsRemoteDataSource>(
    () => AlertsRemoteDataSourceImpl(dio: sl<Dio>(instanceName: 'alertsDio')),
  );
  sl.registerLazySingleton<NewsApiBase>(
    () => NewsApiDio(dio: sl<Dio>(instanceName: 'newsDio')),
  );
}
void _registerDataSources() {
  sl.registerLazySingleton<TopNewsDataSource>(
    () => TopNewsDataSource(newsApi: sl<NewsApiBase>()),
  );
}
void _registerRepositories() {
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(authService: sl<AuthService>()),
  );
  sl.registerLazySingleton<AlertsRepository>(
    () => AlertsRepositoryImpl(remoteDataSource: sl<AlertsRemoteDataSource>()),
  );
  sl.registerLazySingleton<ArticleRepository>(
    () => ArticleRepository(dataSource: sl<TopNewsDataSource>()),
  );
  sl.registerLazySingleton<MapRepository>(
    () => MapRepositoryImpl(),
  );
}
void _registerBlocs() {
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(authRepository: sl<AuthRepository>()),
  );
  sl.registerFactory<AlertsBloc>(       
    () => AlertsBloc(repository: sl<AlertsRepository>()),
  );
  sl.registerFactory<NewsCubit>(
    () => NewsCubit(repository: sl<ArticleRepository>()),
  );
  sl.registerFactory<MapCubit>(
    () => MapCubit(repository: sl<MapRepository>())..loadUrl(),
  );
}
