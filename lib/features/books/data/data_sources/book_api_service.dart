import 'package:dio/dio.dart';
import '../models/book_model.dart';

class BookApiService {
  final Dio dio;

  BookApiService(this.dio);

  Future<List<BookModel>> getBooks() async {
    final response = await dio.get('/Books');
    return (response.data as List)
        .map((json) => BookModel.fromJson(json))
        .toList();
  }

  Future<BookModel> createBook(BookModel book) async {
    final response = await dio.post('/Books', data: book.toJson());
    return BookModel.fromJson(response.data);
  }

  Future<BookModel> updateBook(int id, BookModel book) async {
    final response = await dio.put('/Books/$id', data: book.toJson());
    return BookModel.fromJson(response.data);
  }

  Future<void> deleteBook(int id) async {
    await dio.delete('/Books/$id');
  }
}
