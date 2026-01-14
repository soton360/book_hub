import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/book_repository.dart';

class DeleteBook {
  final BookRepository repository;

  DeleteBook(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteBook(id);
  }
}
