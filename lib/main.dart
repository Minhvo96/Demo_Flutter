import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User List Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: UserListScreen(),
    );
  }
}

class User {
  final String name;
  final String email;
  final int age;

  User(this.name, this.email, this.age);
}

class UserListScreen extends StatelessWidget {
  final List<User> users = [
    User("Minh", "minh@example.com", 25),
    User("Hoang", "hoang@example.com", 28),
    User("Nhung", "nhung@example.com", 30),
    User("Tuyen", "tuyen@example.com", 22),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User List")),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return ListTile(
            leading: CircleAvatar(child: Text(user.name[0])),
            title: Text(user.name),
            subtitle: Text(user.email),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => UserDetailScreen(user: user),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class UserDetailScreen extends StatelessWidget {
  final User user;

  UserDetailScreen({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${user.name}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 8),
            Text("Email: ${user.email}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text("Age: ${user.age}", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
