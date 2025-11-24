
import 'package:flutter/material.dart';
import 'package:library_system/models/books_model.dart';
import 'package:library_system/screens/bookdetailpage.dart';

class bookwidget extends StatelessWidget {
  BooksModel book;
   bookwidget({super.key , required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> bookdetailpage(book: book)));
      },
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            child: Image(image: NetworkImage("${book.imageUrl}") ,errorBuilder:(context, error, stackTrace) => Icon(Icons.book) ,
            ),
          ),
          title: Text("${book.title}"),
          subtitle: Text("${book.price}"),
          trailing: Text("${book.rate}"),
        ),
      ),
    );

  }
}
