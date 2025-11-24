
import 'package:flutter/material.dart';
import 'package:library_system/providers/book_provider.dart';
import 'package:library_system/screens/searchpage.dart';
import 'package:library_system/widgets/bookwidget.dart';
import 'package:provider/provider.dart';

class homepage extends StatelessWidget {
  const homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Books" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold),),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> searchpage()));
        }, icon: Icon(Icons.search_outlined , color: Colors.black,)),
      ),
      body: Consumer<book_provider>(
        builder: (BuildContext context, value, Widget? child) { 
          if(value.books==null){
            value.getbooks();
            return Center(child: CircularProgressIndicator(),);
          }
          else{
            var booklist = value.books?.books;
            return ListView.builder(
              itemCount: booklist?.length,
                itemBuilder: (context , index)=> bookwidget(book: booklist![index]));
          }
        },
      ),
    );
  }
}
