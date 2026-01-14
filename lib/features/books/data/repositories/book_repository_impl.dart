import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/book.dart';
import '../../domain/repositories/book_repository.dart';
import '../data_sources/book_api_service.dart';
import '../models/book_model.dart';

class BookRepositoryImpl implements BookRepository {
  final BookApiService apiService;

  BookRepositoryImpl({required this.apiService});

  @override
  Future<Either<Failure, List<Book>>> getBooks() async {
    try {
      final models = await apiService.getBooks();
      return Right(models);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown server error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Book>> createBook(Book book) async {
    try {
      final model = BookModel.fromEntity(book);
      final result = await apiService.createBook(model);
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown server error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Book>> updateBook(int id, Book book) async {
    try {
      final model = BookModel.fromEntity(book);
      final result = await apiService.updateBook(id, model);
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown server error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteBook(int id) async {
    try {
      await apiService.deleteBook(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown server error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
