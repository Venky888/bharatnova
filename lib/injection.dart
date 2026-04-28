import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../../features/feed/presentation/bloc/feed_bloc.dart';
import '../../features/feed/presentation/bloc/feed_repository.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// External
  sl.registerLazySingleton(() => Dio());

  /// Repository
  sl.registerLazySingleton(() => FeedRepository(sl()));

  /// Bloc 
sl.registerFactory<FeedBloc>(() => FeedBloc(
  FeedRepository(Dio()),
));
}