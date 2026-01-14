import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_books.dart';
import '../../domain/usecases/create_book.dart';
import '../../domain/usecases/update_book.dart';
import '../../domain/usecases/delete_book.dart';
import 'book_event.dart';
import 'book_state.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final GetBooks getBooks;
  final CreateBook createBook;
  final UpdateBook updateBook;
  final DeleteBook deleteBook;

  BookBloc({
    required this.getBooks,
    required this.createBook,
    required this.updateBook,
    required this.deleteBook,
  }) : super(BookInitial()) {
    on<LoadBooksEvent>(_onLoadBooks);
    on<CreateBookEvent>(_onCreateBook);
    on<UpdateBookEvent>(_onUpdateBook);
    on<DeleteBookEvent>(_onDeleteBook);
  }

  Future<void> _onLoadBooks(
    LoadBooksEvent event,
    Emitter<BookState> emit,
  ) async {
    emit(BookLoading());
    final result = await getBooks();
    result.fold(
      (failure) => emit(BookError(failure.message)),
      (books) => emit(BookLoaded(books)),
    );
  }

  Future<void> _onCreateBook(
    CreateBookEvent event,
    Emitter<BookState> emit,
  ) async {
    emit(BookLoading());
    final result = await createBook(event.book);
    result.fold((failure) => emit(BookError(failure.message)), (book) {
      emit(const BookOperationSuccess('Book created successfully'));
      add(LoadBooksEvent());
    });
  }

  Future<void> _onUpdateBook(
    UpdateBookEvent event,
    Emitter<BookState> emit,
  ) async {
    emit(BookLoading());
    final result = await updateBook(event.id, event.book);
    result.fold((failure) => emit(BookError(failure.message)), (book) {
      emit(const BookOperationSuccess('Book updated successfully'));
      add(LoadBooksEvent());
    });
  }

  Future<void> _onDeleteBook(
    DeleteBookEvent event,
    Emitter<BookState> emit,
  ) async {
    emit(BookLoading());
    final result = await deleteBook(event.id);
    result.fold((failure) => emit(BookError(failure.message)), (_) {
      emit(const BookOperationSuccess('Book deleted successfully'));
      add(LoadBooksEvent());
    });
  }
}
