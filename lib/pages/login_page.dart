import 'package:flutter/material.dart';
import 'package:flutter_catalouge/pages/home_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 27.0),
          child: Column(
            children: [
              Image.asset("assets/images/login_page.png",
               fit: BoxFit.scaleDown),
               SizedBox(height: 20,child: Text("20 px Sized Box"),),
          
              Text(
                'Welcome',
                style: TextStyle(fontSize: 24,
                 fontWeight: FontWeight.bold,
                 ),
              ),
          
              TextFormField(
                decoration: InputDecoration(
                  hintText: "@example123",
                  
                  labelText: "Username",
                ),
              ),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Enter Password",
                  labelText: "Password",
                  
                  
                ),
              ),

              SizedBox(
                height: 20,
              ),
              ElevatedButton(
              
              onPressed: (){
                
                print("Hellow World");
              }, 
              child: Text('Login'),
              style: TextButton.styleFrom(),)
             

          
          
          
          
          
            ],
          ),
        ),
      ),
    );
  }
}
