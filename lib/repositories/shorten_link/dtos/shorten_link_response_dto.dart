class ShortenLinkLinksDto {
  final String self;
  final String short;

  const ShortenLinkLinksDto({
    required this.self,
    required this.short,
  });

  factory ShortenLinkLinksDto.fromJson(Map<String, dynamic> json) {
    return ShortenLinkLinksDto(
      self: json['self'] as String? ?? '',
      short: json['short'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'self': self,
        'short': short,
      };
}

class ShortenLinkResponseDto {
  final String alias;
  final ShortenLinkLinksDto links;

  const ShortenLinkResponseDto({
    required this.alias,
    required this.links,
  });

  factory ShortenLinkResponseDto.fromJson(Map<String, dynamic> json) {
    return ShortenLinkResponseDto(
      alias: json['alias'] as String? ?? '',
      links: ShortenLinkLinksDto.fromJson(
        (json['_links'] as Map<String, dynamic>?) ??
            (json['links'] as Map<String, dynamic>?) ??
            {},
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'alias': alias,
        '_links': links.toJson(),
      };
}
