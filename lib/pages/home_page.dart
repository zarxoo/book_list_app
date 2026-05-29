import 'package:flutter/material.dart';

import '../models/book.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {

  HomePage({super.key});

  final List<Book> books = [

    Book(
      title: 'Flutter Basics',
      author: 'Maulvi',
      description: 'Belajar dasar Flutter.',
      year: 2026,
    ),

    Book(
      title: 'Cyber Security',
      author: 'Azami',
      description: 'Pengenalan cyber security.',
      year: 2025,
    ),

    Book(
      title: 'Networking',
      author: 'Budi',
      description: 'Belajar jaringan komputer.',
      year: 2024,
    ),

    Book(
      title: 'Linux Guide',
      author: 'Andi',
      description: 'Panduan Linux untuk pemula.',
      year: 2023,
    ),

    Book(
      title: 'UI UX Design',
      author: 'Sinta',
      description: 'Dasar desain UI UX.',
      year: 2022,
    ),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Book List App'),
      ),

      body: ListView.builder(

        itemCount: books.length,

        itemBuilder: (context, index) {

          final book = books[index];

          return ListTile(

            leading: Hero(

              tag: book.title,

              child: const Icon(
                Icons.book,
                color: Colors.blue,
              ),
            ),

            title: Text(book.title),

            subtitle: Text(book.author),

            onTap: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) => DetailPage(
                    book: book,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}