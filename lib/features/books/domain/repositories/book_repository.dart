import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/book.dart';

abstract class BookRepository {
  Future<Either<Failure, List<Book>>> getBooks();
  Future<Either<Failure, Book>> createBook(Book book);
  Future<Either<Failure, Book>> updateBook(int id, Book book);
  Future<Either<Failure, void>> deleteBook(int id);
}
