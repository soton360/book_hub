import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/book.dart';
import '../repositories/book_repository.dart';

class UpdateBook {
  final BookRepository repository;

  UpdateBook(this.repository);

  Future<Either<Failure, Book>> call(int id, Book book) async {
    return await repository.updateBook(id, book);
  }
}
