import 'package:flutter/material.dart';
import 'package:flutter_catalouge/utils/routes.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}
String name = "";
bool changeButton = false;

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Material(
      
      
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 27.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset("assets/images/login_page.png",
                 fit: BoxFit.cover,
                 ),
                 SizedBox(height: 20,),
                 
            
                Text(
                  'Welcome $name',
                  style: TextStyle(fontSize: 24,
                   fontWeight: FontWeight.bold,
                   ),
                ),
            
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "@example123",
                    
                    labelText: "Username",
                  ),
                  onChanged: (value){
                    name = value;
                    
                    
                    setState(() {
                  
                });
                  },
                  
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
                // ElevatedButton(
                
                // onPressed: (){

                //   Navigator.pushNamed(context,MyRoutes.homeRoute);
                  
                //   print("Hellow World");
                // }, 
                // child: Text('Login'),
                // style: TextButton.styleFrom(

                //   minimumSize: Size(300, 40)
                // ),
                
                
                
                
                // )
                InkWell(
                  onTap:  ()async {
                    setState(() {
                       changeButton = true;
                      
                    });

                    await Future.delayed(Duration(seconds: 1));

                    Navigator.pushNamed(context,MyRoutes.homeRoute);
                  } ,
                  child:AnimatedContainer(
                    duration: Duration(seconds: 1),
                    width: changeButton? 130 : 150,
                    height: 50,
                    // color: Colors.deepPurple,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      // shape: changeButton? BoxShape.circle : BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(changeButton? 25 : 8),
                    ),
                    
                    child: changeButton? Icon(Icons.done,color: Colors.white,):Text('Login',
                    style: TextStyle(color: Colors.white, 
                    fontWeight: FontWeight.bold,
                    fontSize: 18,)),
                  
                  
                  
                  ),
                ),
               
            
            
            
            
            
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}
