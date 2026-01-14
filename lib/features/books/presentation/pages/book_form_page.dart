import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/book.dart';
import '../bloc/book_bloc.dart';
import '../bloc/book_event.dart';

class BookFormPage extends StatefulWidget {
  final Book? book;
  const BookFormPage({super.key, this.book});

  @override
  State<BookFormPage> createState() => _BookFormPageState();
}

class _BookFormPageState extends State<BookFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _pageCountController;
  late TextEditingController _excerptController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.book?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.book?.description ?? '',
    );
    _pageCountController = TextEditingController(
      text: widget.book?.pageCount.toString() ?? '0',
    );
    _excerptController = TextEditingController(
      text: widget.book?.excerpt ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _pageCountController.dispose();
    _excerptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.book != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Book' : 'Add Book')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a title' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a description' : null,
              ),
              TextFormField(
                controller: _pageCountController,
                decoration: const InputDecoration(labelText: 'Page Count'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter page count' : null,
              ),
              TextFormField(
                controller: _excerptController,
                decoration: const InputDecoration(labelText: 'Excerpt'),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final book = Book(
                      id: widget.book?.id ?? 0,
                      title: _titleController.text,
                      description: _descriptionController.text,
                      pageCount: int.tryParse(_pageCountController.text) ?? 0,
                      excerpt: _excerptController.text,
                      publishDate: widget.book?.publishDate ?? DateTime.now(),
                    );

                    if (isEditing) {
                      context.read<BookBloc>().add(
                        UpdateBookEvent(book.id, book),
                      );
                    } else {
                      context.read<BookBloc>().add(CreateBookEvent(book));
                    }
                    Navigator.pop(context);
                  }
                },
                child: Text(isEditing ? 'Update' : 'Create'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
