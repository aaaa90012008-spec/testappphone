import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'profile_page.dart';

class LoginPageAPI extends StatefulWidget {
  @override
  State<LoginPageAPI> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPageAPI> {
  final usernameCtrl = TextEditingController(text: "emilys");
  final passwordCtrl = TextEditingController(text: "emilyspass");

  bool isLoading = false;
  String errorText = "";

  Future<void> login() async {
    setState(() {
      isLoading = true;
      errorText = "";
    });

    final response = await http.post(
      Uri.parse("https://dummyjson.com/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": usernameCtrl.text.trim(),
        "password": passwordCtrl.text.trim(),
        "expiresInMins": 30,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final access = data["accessToken"];

      final meRes = await http.get(
        Uri.parse("https://dummyjson.com/auth/me"),
        headers: {"Authorization": "Bearer $access"},
      );

      if (meRes.statusCode == 200) {
        final user = jsonDecode(meRes.body);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ProfilePage(user: user)),
        );
      } else {
        errorText = "Lỗi lấy profile!";
      }
    } else {
      errorText = "Sai username hoặc password!";
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueAccent, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blueAccent,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: usernameCtrl,
                    decoration: InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: passwordCtrl,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  if (errorText.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        errorText,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: isLoading ? null : login,
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("ĐĂNG NHẬP"),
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
