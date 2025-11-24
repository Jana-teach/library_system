import 'package:dio/dio.dart';
import 'package:library_system/models/books_model.dart';

class book_service{
  static Dio dio = Dio();
  
  static Future<BooksList> getbooks()async{
    try {
      Response response = await dio.get(
          "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
      return BooksList.fromjson(response.data);
    }on DioException catch(error){
      throw Exception(error);
    } catch(other){
      throw Exception(other);
    }
  }
  
  static Future<BooksList> getbookbyname({required String query})async{
    try {
      Response response = await dio.get(
          "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?BookName=$query");
      return BooksList.fromjson(response.data);
    }on DioException catch(error){
      throw Exception(error);
    }catch(other) {
      throw Exception(other);
    }
  }
}