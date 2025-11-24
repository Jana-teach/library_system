import 'package:flutter/widgets.dart';
import 'package:library_system/models/auth_model.dart';
import 'package:library_system/services/auth_service.dart';

class auth_provider extends ChangeNotifier{
  SignUpModel ? signmodel ;

  Future<void> signup({required String name , required String email , required String password , required String phoneNumber}) async{
    signmodel = await auth_service.signup(name: name, email: email, password: password, phoneNumber: phoneNumber);
  }

  LoginModel? loginmodel;

  Future<void> login({required String email , required String password}) async{
    loginmodel = await auth_service.login(email: email, password: password);
  }
}