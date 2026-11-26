import 'package:superhero/features/home/domain/hero.dart';
import 'package:superhero/features/home/domain/hero_repository.dart';
import 'package:superhero/features/home/domain/power_stats.dart';
import 'package:superhero/features/home/infrastructure/local/hero_dao.dart';
import 'package:superhero/features/home/infrastructure/local/hero_entity.dart';
import 'package:superhero/features/home/infrastructure/remote/hero_api.dart';
import 'package:superhero/features/home/infrastructure/remote/hero_dto.dart';

class HeroRepositoryImpl implements HeroRepository {
  final HeroApi _api;
  final HeroDao _dao;

  const new({required this._api, required this._dao});

  @override
  Future<List<Hero>> searchHeroes(String query) async {
    try {
      List<HeroDto> dtos = await _api.searchHeroes(query);

      List<HeroEntity> entities = dtos
          .map(
            (dto) => HeroEntity(
              id: int.tryParse(dto.id) ?? 0,
              name: dto.name,
              image: dto.image.url,
              intelligence: int.tryParse(dto.powerStats.intelligence) ?? 0,
              strength: int.tryParse(dto.powerStats.strength) ?? 0,
              speed: int.tryParse(dto.powerStats.speed) ?? 0,
              durability: int.tryParse(dto.powerStats.durability) ?? 0,
              power: int.tryParse(dto.powerStats.power) ?? 0,
              combat: int.tryParse(dto.powerStats.combat) ?? 0,
            ),
          )
          .toList();

      for (var entity in entities) {
        await _dao.insertHero(entity);
      }
    } catch (e) {
      print('Error saving heroes to local database: $e');
    }

    List<HeroEntity> localEntities = await _dao.searchHeroes(query);

    return localEntities
        .map(
          (entity) => Hero(
            id: entity.id,
            name: entity.name,
            powerStats: PowerStats(
              intelligence: entity.intelligence,
              strength: entity.strength,
              speed: entity.speed,
              durability: entity.durability,
              power: entity.power,
              combat: entity.combat,
            ),
            image: entity.image,
          ),
        )
        .toList();
  }
}
