
import 'package:flutter/material.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/screens/homepage.dart';
import 'package:library_system/screens/signuppage.dart';
import 'package:provider/provider.dart';

class loginpage extends StatelessWidget {
  final formkey = GlobalKey<FormState>();
  TextEditingController email_controller = TextEditingController();
  TextEditingController pass_controller = TextEditingController();
   loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    var prov = Provider.of<auth_provider>(context);
    return Scaffold(
      appBar:  AppBar(
        title: Text("Login" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold),),
        centerTitle:  true,
      ),
      body: Column(
        children: [
          Icon(Icons.account_circle , size: 170, color: Colors.blueGrey,),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: formkey,
                child: Column(
              children: [
                TextFormField(
                  controller: email_controller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)
                    ),
                    label: Text("Email")
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return "email is required" ;
                    }
                    else if(!value.contains("@")){
                      return " invalid email";
                    }
                  },
                ) ,
                SizedBox(height: 10,),
                TextFormField(
                  controller: pass_controller,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                      ),
                      label: Text("Password")
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return "password is required" ;
                    }
                  }
                ) ,

                SizedBox(height: 20,),
                ElevatedButton(onPressed: () async{
                  if(formkey.currentState!.validate())
                  {
                   await prov.login(email: email_controller.text, password: pass_controller.text);
                    if(prov.loginmodel?.status == true){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${prov.loginmodel?.message}") , backgroundColor: Colors.green,)
                      );
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> homepage()));
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${prov.loginmodel?.message}") , backgroundColor: Colors.red,)
                      );
                    }
                  }
                },
                    child: Text("Login" , style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                ),
                SizedBox(height: 5,),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> signuppage()));
                  },
                    child: Text("Doesn't have an account ? SIGNUP" , style: TextStyle(color: Colors.grey),))
              ],
            )),
          )
        ],
      ),
    );
  }
}
