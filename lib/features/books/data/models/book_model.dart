import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/book.dart';

part 'book_model.g.dart';

@JsonSerializable()
class BookModel extends Book {
  const BookModel({
    required super.id,
    required super.title,
    required super.description,
    required super.pageCount,
    required super.excerpt,
    required super.publishDate,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookModelToJson(this);

  factory BookModel.fromEntity(Book book) {
    return BookModel(
      id: book.id,
      title: book.title,
      description: book.description,
      pageCount: book.pageCount,
      excerpt: book.excerpt,
      publishDate: book.publishDate,
    );
  }
}
