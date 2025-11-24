import 'package:flutter/widgets.dart';
import 'package:library_system/models/books_model.dart';
import 'package:library_system/services/book_service.dart';

class book_provider extends ChangeNotifier{
  BooksList? books ;

  Future<void> getbooks()async{
    books = await book_service.getbooks();
    notifyListeners();
  }

   BooksList ? serchbooks;
  Future<void> getbookbysearch({required String query})async{
    serchbooks = await book_service.getbookbyname(query: query);
    notifyListeners();
  }
}