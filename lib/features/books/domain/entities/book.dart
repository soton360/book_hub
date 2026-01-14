import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final int id;
  final String title;
  final String description;
  final int pageCount;
  final String excerpt;
  final DateTime publishDate;

  const Book({
    required this.id,
    required this.title,
    required this.description,
    required this.pageCount,
    required this.excerpt,
    required this.publishDate,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    pageCount,
    excerpt,
    publishDate,
  ];
}
