// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookModel _$BookModelFromJson(Map<String, dynamic> json) => BookModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  pageCount: (json['pageCount'] as num).toInt(),
  excerpt: json['excerpt'] as String,
  publishDate: DateTime.parse(json['publishDate'] as String),
);

Map<String, dynamic> _$BookModelToJson(BookModel instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'pageCount': instance.pageCount,
  'excerpt': instance.excerpt,
  'publishDate': instance.publishDate.toIso8601String(),
};
