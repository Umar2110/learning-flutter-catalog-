import 'package:flutter/material.dart';
import 'package:flutter_catalouge/utils/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changeButton = false;
  final _formKey = GlobalKey<FormState>();
  moveToHome(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        changeButton = true;
      });

      await Future.delayed(Duration(seconds: 1));

      await Navigator.pushNamed(context, MyRoutes.homeRoute);

      setState(() {
        changeButton = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 27.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/login_page.png",
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 20),

                  Text(
                    'Welcome $name',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "@example123",

                      labelText: "Username",
                    ),
                    onChanged: (value) {
                      name = value;

                      setState(() {});
                    },

                    validator: (value) {
                      //this woould be also works
                      if (value == null || value.isEmpty) {
                        return "Username shouldn't be empty";
                      } else if (value.length < 8) {
                        return "atleast 8 character";
                      }

                      return null;
                    },
                  ),

                  TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Enter Password",
                      labelText: "Password",
                    ),

                    validator: (value) {
                      // value = ""; this woould be also works
                      if (value == null || value.isEmpty) {
                        return "Password shouldn't be empty";
                      } else if (value.length < 6) {
                        return "atleast 6 character";
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 20),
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
                  Material(
                    color: Colors.greenAccent,
                    borderRadius: BorderRadius.circular(changeButton ? 25 : 9),

                    child: InkWell(
                      onTap: () => moveToHome(context),
                      child: AnimatedContainer(
                        duration: Duration(seconds: 1),
                        width: changeButton ? 130 : 150,
                        height: 50,
                        // color: Colors.deepPurple,
                        alignment: Alignment.center,

                        child: changeButton
                            ? Icon(Icons.done, color: Colors.white)
                            : Text(
                                'Login',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
