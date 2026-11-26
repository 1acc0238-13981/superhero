class HeroImageDto {
  final String url;

  const new({required this.url});

  factory HeroImageDto.fromJson(Map<String, dynamic> json) {
    return HeroImageDto(url: json['url']);
  }
}
