import 'package:superhero/features/home/infrastructure/remote/hero_image_dto.dart';
import 'package:superhero/features/home/infrastructure/remote/power_stats_dto.dart';

class HeroDto {
  final String id;
  final String name;
  final PowerStatsDto powerStats;
  final HeroImageDto image;

  const new({
    required this.id,
    required this.name,
    required this.powerStats,
    required this.image,
  });

  factory HeroDto.fromJson(Map<String, dynamic> json) {
    return HeroDto(
      id: json['id'],
      name: json['name'],
      powerStats: PowerStatsDto.fromJson(json['powerstats']),
      image: HeroImageDto.fromJson(json['image']),
    );
  }
}
