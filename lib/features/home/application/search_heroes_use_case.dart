import 'package:superhero/features/home/domain/hero.dart';
import 'package:superhero/features/home/domain/hero_repository.dart';

class SearchHeroesUseCase {

  final HeroRepository _repository;

  const new({required this._repository});

  Future<List<Hero>> execute(String query) async {
    return await _repository.searchHeroes(query);
  }
}