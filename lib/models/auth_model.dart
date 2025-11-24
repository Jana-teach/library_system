import 'package:library_system/models/user_model.dart';

class SignUpModel {
  final String message;
  final bool status;

  SignUpModel({required this.message, required this.status});

  factory SignUpModel.fromjson(Map<String, dynamic> json) {
    return SignUpModel(message: json["message"], status: json["statusCode"]);
  }
}

class LoginModel {
  final String message;
  final bool status;
  final User? user;

  LoginModel({required this.message, required this.status, required this.user});

  factory LoginModel.fromjson(Map<String, dynamic> json) {
    return LoginModel(
      message: json["message"],
      status: json["statusCode"],
      user: User.fromjson(json["user"]??{}),
    );
  }
}


