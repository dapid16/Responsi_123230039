class Book {
  final String title;
  final String originalTitle;
  final String releaseDate;
  final String description;
  final int pages;
  final String cover;
  final int index;

  Book({
    required this.title,
    required this.originalTitle,
    required this.releaseDate,
    required this.description,
    required this.pages,
    required this.cover,
    required this.index,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? '',
      originalTitle: json['originalTitle'] ?? '',
      releaseDate: json['releaseDate'] ?? '',
      description: json['description'] ?? '',
      pages: json['pages'] ?? 0,
      cover: json['cover'] ?? '',
      index: json['index'] ?? 0,
    );
  }
}
