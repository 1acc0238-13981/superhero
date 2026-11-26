import 'package:get_it/get_it.dart';
import 'package:superhero/features/home/application/search_heroes_use_case.dart';
import 'package:superhero/features/home/domain/hero_repository.dart';
import 'package:superhero/features/home/infrastructure/local/app_database.dart';
import 'package:superhero/features/home/infrastructure/local/hero_dao.dart';
import 'package:superhero/features/home/infrastructure/remote/hero_api.dart';
import 'package:superhero/features/home/infrastructure/hero_repository_impl.dart';
import 'package:superhero/features/home/presentation/home_view_model.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  getIt.registerLazySingleton<HeroDao>(
    () => HeroDao(database: getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<HeroApi>(() => HeroApi());

  getIt.registerLazySingleton<HeroRepository>(
    () => HeroRepositoryImpl(api: getIt<HeroApi>(), dao: getIt<HeroDao>()),
  );
  getIt.registerLazySingleton<SearchHeroesUseCase>(
    () => SearchHeroesUseCase(repository: getIt<HeroRepository>()),
  );
  getIt.registerFactory<HomeViewModel>(
    () => HomeViewModel(searchHeroesUseCase: getIt<SearchHeroesUseCase>()),
  );
}
