
import 'package:flutter/material.dart';
import 'package:library_system/models/books_model.dart';
import 'package:library_system/providers/book_provider.dart';
import 'package:provider/provider.dart';

class bookdetailpage extends StatelessWidget {
  BooksModel book ;
   bookdetailpage({super.key , required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Book Details" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              Container(child: Image(image: NetworkImage("${book.imageUrl}") ,errorBuilder: (context, error, stackTrace) => Icon(Icons.book , size: 170,),),),
              SizedBox(height: 5,),
              Text("${book.title}" , style: TextStyle(color: Colors.blueGrey , fontWeight: FontWeight.bold ,fontSize: 25),),
              Text("${book.author}" ,style: TextStyle(fontWeight: FontWeight.bold),),
              Text("${book.rate}" , style: TextStyle(color: Colors.red , fontWeight: FontWeight.bold),),
              Text("${book.description}"),
            ],
          ),
        ),
      ),
    );
  }
}
