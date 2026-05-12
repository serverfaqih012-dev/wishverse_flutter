import 'package:anime_game_whislist/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => 
        _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formData = <String, dynamic>{};
  bool isHidden = true;

Widget buildEmailField() {
  return TextFormField(
    decoration: InputDecoration(
      labelText: "Email",
      prefixIcon: Icon(Icons.email),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    validator: (value) {
      if (value!.isEmpty) {
        return "Email is required";
      }
      if (!RegExp(
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+\-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
      ).hasMatch(value)) {
        return "Invalid email";
      }
      return null;
    },
    onChanged: (value) {
      formData["email"] = value;
    }
  );
}

Widget buildPasswordField() {
  return TextFormField(
    obscureText: isHidden,
    decoration: InputDecoration(
      labelText: "Password",
      prefixIcon: Icon(Icons.lock),
      suffixIcon: IconButton(
        icon: Icon(
          isHidden
            ? Icons.visibility_off
            : Icons.visibility,
        ),
        onPressed: () {
          setState(() {
            isHidden = !isHidden;
          });
        },
      ),
      border: OutlineInputBorder(
        borderRadius: 
        BorderRadius.circular(16),
      ),
    ),
    validator: (value) {
      if (value!.length < 6) {
        return "Password minimal 6 karakter";
      }
      return null;
    },
    onChanged: (value) {
      formData["password"] = value;
    },
  );
}

Widget buildSubmitButton() {
  return SizedBox(
    width: double.infinity,
    height: 55,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
      ),
      onPressed: () {
        String email =
        formData["email"] ?? "";
        String password =
        formData["password"] ?? "";

        if (email.isEmpty) {
          Get.snackbar(
            "Error",
            "Email wajib diisi",
          colorText: Colors.orange,
          snackPosition: SnackPosition.BOTTOM,
          );
        }
        else if (!RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+\-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
        ).hasMatch(email)) {
        Get.snackbar(
          "Error",
          "Format email salah",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
       }
       else if (password.length < 6) {
        Get.snackbar(
          "Error",
          "Password minimal 6 karakter",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
       }
       else {
        Get.snackbar(
          "Succes",
          "Login Berhasil",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.to(
        HomeScreen(),
       );
      }
     },
      child: Text(
        "Login",
        style:  TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.lock, size: 100, color: Colors.deepPurple,
              ),
              SizedBox(height: 20),
              Text("WISHVERSE LOGIN",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
               ),
              ),
              SizedBox(height: 10),
              Text(
                "Login to continue",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Play it. Watch it. Wish it",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 40),
              buildEmailField(),
              SizedBox(height: 20),
              buildPasswordField(),
              SizedBox(height: 30),
              buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }
} 