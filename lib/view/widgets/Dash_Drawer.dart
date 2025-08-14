import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:main_project_ziya/view/screens/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeDrawer extends StatelessWidget {
  Future<void> logoutUser(BuildContext context) async {
  try {
   
    await FirebaseAuth.instance.signOut();

    
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

   
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Logout failed: ${e.toString()}')),
    );
  }
}
  final String userName;

  const HomeDrawer({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(userName),
            accountEmail:  Text("user@example.com"),
            currentAccountPicture: const CircleAvatar(
             child: Icon(Icons.person)
            ),
          ),ListTile(
            leading: const Icon(Icons.task_alt),
            title: const Text("View Task"),
           
          ),
         
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text("Wallet"),
           
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text("Earnings"),
         
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text("Notifications"),
           
          ),
           ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text("Task History"),
            
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {logoutUser(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Use logout from AppBar")),
              );
            },
          ), 
        ],
      ),
    );
  }
}
