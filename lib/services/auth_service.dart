import 'package:dio/dio.dart';
import 'package:library_system/models/auth_model.dart';

class auth_service {
  static Dio dio = Dio();
  
  static Future<SignUpModel> signup({required String name , required String email , required String password , required String phoneNumber}) async{
    try {
      Response response = await dio.post(
          "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
          data: {
            "name": name,
            "email": email,
            "password": password,
            "phoneNubmer": phoneNumber
          });
      return SignUpModel.fromjson(response.data);
    }on DioException catch(error){
      throw Exception(error);
    } catch(other){
      throw Exception(other);
    }
  }
  
  static Future<LoginModel> login({required String email , required String password}) async{
    try {
      Response response = await dio.post(
          "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
          data: {
            "email": email,
            "password": password
          });
      return LoginModel.fromjson(response.data);
    }on DioException catch(error){
      throw Exception(error);
    } catch(other){
      throw(other);
    }
  }
}