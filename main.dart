import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // 🔔 Alert Dialog
  void showAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Alert"),
        content: const Text("This is an alert dialog"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // ❓ Confirmation Dialog
  void showConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirmation"),
        content: const Text("Do you want to continue?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  // 🍿 SnackBar Popup
  void showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("This is a SnackBar popup"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // ⬆ Bottom Sheet Popup
  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SizedBox(
        height: 200,
        child: Column(
          children: const [
            ListTile(
              leading: Icon(Icons.camera),
              title: Text("Camera"),
            ),
            ListTile(
              leading: Icon(Icons.photo),
              title: Text("Gallery"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: const Text("My Work"),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search))
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome to my app",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => showAlert(context),
              child: const Text("Show Alert Dialog"),
            ),

            ElevatedButton(
              onPressed: () => showConfirmDialog(context),
              child: const Text("Show Confirmation Dialog"),
            ),

            ElevatedButton(
              onPressed: () => showSnackBar(context),
              child: const Text("Show SnackBar Popup"),
            ),

            ElevatedButton(
              onPressed: () => showBottomSheet(context),
              child: const Text("Show Bottom Sheet"),
            ),
          ],
        ),
      ),
    );
  }
}



