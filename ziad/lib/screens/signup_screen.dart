import 'package:e_commerce_sewedy/providers/auth_provider.dart';
import 'package:e_commerce_sewedy/screens/login_screen.dart';
import 'package:e_commerce_sewedy/widgets/custom_form_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: const Text('SignUp Screen')),
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              controller: emailController,
              labelText: "Email",
              icon: Icons.email,
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'Please enter your email';
                }
                if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(p0)) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),
            CustomTextField(
              controller: nameController,
              labelText: "Name",
              icon: Icons.person,
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            CustomTextField(
              controller: contactController,
              labelText: "Contact",
              icon: Icons.phone,
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'Please enter your contact number';
                }
                if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(p0)) {
                  return 'Please enter a valid contact number';
                }
                return null;
              },
            ),

            CustomTextField(
              controller: passwordController,
              labelText: "Password",
              icon: Icons.lock,
              obscureText: true,
              validator: (p0) {
                if (p0 == null || p0.isEmpty) {
                  return 'Please enter your password';
                }
                if (p0.length < 6) {
                  return 'Password must be at least 6 characters long';
                }
                return null;
              },
            ),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  await myProvider.signUp(
                    email: emailController.text,
                    password: passwordController.text,
                    name: nameController.text,
                    contact: contactController.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      duration: Duration(seconds: 2),
                      content: Text(myProvider.user?.message ?? ""),
                    ),
                  );

                  if (myProvider.user?.status == true) {
                    // Navigate to login screen or another screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  }
                }
              },
              child: Text('Sing Up'),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              child: Text("Do you have an account? Login"),
            ),
          ],
        ),
      ),
    );
  }
}
