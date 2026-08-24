class ShortenLinkRequestDto {
  final String url;

  const ShortenLinkRequestDto({required this.url});

  Map<String, dynamic> toJson() => {
        'url': url,
      };

  factory ShortenLinkRequestDto.fromJson(Map<String, dynamic> json) {
    return ShortenLinkRequestDto(
      url: json['url'] as String,
    );
  }
}
