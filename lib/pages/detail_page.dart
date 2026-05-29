import 'package:flutter/material.dart';
import '../models/book.dart';

class DetailPage extends StatelessWidget {

  final Book book;

  const DetailPage({
    super.key,
    required this.book,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(book.title),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Hero(

              tag: book.title,

              child: const Icon(
                Icons.book,
                size: 120,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              book.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Author: ${book.author}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              'Year: ${book.year}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              book.description,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}