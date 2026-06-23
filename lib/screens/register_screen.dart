import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future register() async {
  final response = await http.post(
  Uri.parse("http://172.20.10.4:8000/api/register"),
  body: {
    "name": nameController.text,
    "email": emailController.text,
    "password": passwordController.text,
  },
);

print("STATUS: ${response.statusCode}");
print("BODY: ${response.body}");

  if (response.statusCode == 200 || response.statusCode == 201) {
    if (!mounted) return;
    Navigator.pop(context);
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Register gagal: ${response.body}")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F172A),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text("REGISTER",
                style: TextStyle(color: Colors.white, fontSize: 24)),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: "Nama",
                filled: true,
                fillColor: Colors.white10,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                hintText: "Email",
                filled: true,
                fillColor: Colors.white10,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: "Password",
                filled: true,
                fillColor: Colors.white10,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: register,
              child: const Text("REGISTER"),
            ),
          ],
        ),
      ),
    );
  }
}