import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../network/dio_client.dart';
import '../../features/books/data/data_sources/book_api_service.dart';
import '../../features/books/data/repositories/book_repository_impl.dart';
import '../../features/books/domain/repositories/book_repository.dart';
import '../../features/books/domain/usecases/get_books.dart';
import '../../features/books/domain/usecases/create_book.dart';
import '../../features/books/domain/usecases/update_book.dart';
import '../../features/books/domain/usecases/delete_book.dart';
import '../../features/books/presentation/bloc/book_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Books

  // Bloc
  sl.registerFactory(
    () => BookBloc(
      getBooks: sl(),
      createBook: sl(),
      updateBook: sl(),
      deleteBook: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetBooks(sl()));
  sl.registerLazySingleton(() => CreateBook(sl()));
  sl.registerLazySingleton(() => UpdateBook(sl()));
  sl.registerLazySingleton(() => DeleteBook(sl()));

  // Repository
  sl.registerLazySingleton<BookRepository>(
    () => BookRepositoryImpl(apiService: sl()),
  );

  // Data sources
  sl.registerLazySingleton(() => BookApiService(sl<DioClient>().dio));

  // Core
  sl.registerLazySingleton(() => DioClient(sl()));

  // External
  sl.registerLazySingleton(() => Dio());
}
