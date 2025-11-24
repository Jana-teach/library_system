
import 'package:flutter/material.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/screens/loginpage.dart';
import 'package:provider/provider.dart';

class signuppage extends StatelessWidget {
  final formkey = GlobalKey<FormState>();
  TextEditingController email_controller = TextEditingController();
  TextEditingController pass_controller = TextEditingController();
  TextEditingController phone_controller = TextEditingController();
  TextEditingController name_controller = TextEditingController();
   signuppage({super.key});

  @override
  Widget build(BuildContext context) {
    var prov = Provider.of<auth_provider>(context);
    return Scaffold(
      appBar:  AppBar(
        title: Text("SignUp" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold),),
        centerTitle:  true,
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
              key: formkey,
              child: Column(
                children: [
                  TextFormField(
                    controller: name_controller,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)
                        ),
                        label: Text("Name")
                    ),
                    validator: (value){
                      if(value==null || value.isEmpty){
                        return "name is required" ;
                      }
                    },
                  ) ,
                  SizedBox(height: 10,),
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
                          return "email is required" ;
                        }
                      }
                  ),
                  SizedBox(height: 10,),
                  TextFormField(
                      controller: phone_controller,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)
                          ),
                          label: Text("Phone Number")
                      ),
                      validator: (value){
                        if(value==null || value.isEmpty){
                          return "phone is required" ;
                        }
                        if(value.length<11){
                          return "phone number is invalid , must be 11 number";
                        }
                      }
                  ) ,
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () async{
                    if(formkey.currentState!.validate())
                    {
                      await prov.signup(name: name_controller.text,
                          email: email_controller.text,
                          password: pass_controller.text,
                          phoneNumber: phone_controller.text);
                      if(prov.signmodel?.status == true){
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${prov.signmodel?.message}") , backgroundColor: Colors.green,)
                        );
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> loginpage()));
                      }
                      else{
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${prov.signmodel?.message}") , backgroundColor: Colors.red,)
                        );
                      }
                    }
                  },
                    child: Text("Register" , style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                  ),
                  SizedBox(height: 5,),
                  GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> loginpage()));
                      },
                      child: Text("Already have an account? LOGIN" , style: TextStyle(color: Colors.grey),))
                ],
              )),
        )
      ],),
    );
  }
}
