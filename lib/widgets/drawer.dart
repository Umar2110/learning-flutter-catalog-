import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  final imageUrl =
      "https://tse3.mm.bing.net/th/id/OIP.m6yEhisq7IZkxXqpbkHR8QHaE6?rs=1&pid=ImgDetMain&o=7&rm=3";
  // const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.deepPurple,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,

              child: UserAccountsDrawerHeader(
                accountName: Text('Umar'),
                accountEmail: Text('umikhanllc@gmail.com'),
                currentAccountPicture: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(imageUrl),
                ),
              ),
            ),

            ListTile(
              onTap: () {
                print("Home Tapped");
              },
              leading: Icon(CupertinoIcons.home, color: Colors.white),
              title: Text(
                'Home',
                style: TextStyle(color: Colors.white),
                textScaleFactor: 1.2,
              ),
            ),
            ListTile(
              onTap: () {
                print("Profile Tapped");
              },
              leading: Icon(
                CupertinoIcons.profile_circled,
                color: Colors.white,
              ),
              title: Text(
                'Profile',
                style: TextStyle(color: Colors.white),
                textScaleFactor: 1.2,
              ),
            ),
            ListTile(
              onTap: () {
                print("Email Tapped");
              },
              leading: Icon(CupertinoIcons.mail, color: Colors.white),
              title: Text(
                'Email me',
                style: TextStyle(color: Colors.white),
                textScaleFactor: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
