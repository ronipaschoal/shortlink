class ShortcutEntry {
  final String alias;
  final String shortUrl;
  final String originalUrl;

  const ShortcutEntry({
    required this.alias,
    required this.shortUrl,
    required this.originalUrl,
  });

  factory ShortcutEntry.fromJson(Map<String, dynamic> json) {
    return ShortcutEntry(
      alias: json['alias'] as String? ?? '',
      shortUrl: json['shortUrl'] as String? ?? '',
      originalUrl: json['originalUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'alias': alias,
        'shortUrl': shortUrl,
        'originalUrl': originalUrl,
      };
}
