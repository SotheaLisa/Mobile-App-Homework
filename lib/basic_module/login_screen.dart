import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _buildPanel(),
      ),
    );
  }

  Widget _buildPanel() {
    return Container(
      constraints: BoxConstraints(maxWidth: 600),
      padding: EdgeInsets.all(8.0),
      alignment: Alignment.center,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPasswordTextField(),
              _buildEmailTextField(),
              _buildLoginButton(),
            ],
          ),
        ),
      ),
    );
  }

  final _emailCtrl = TextEditingController();

  // final _emailCtrl = TextEditingController();
  // final _passwordCtrl = TextEditingController();

  // bool _hidePassword = true;

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     body: _buildBody(),
  //   );
  // }

  // Widget _buildBody() {
  //   final bg = "https://www.shutterstock.com/blog/wp-content/uploads/sites/5/2020/07/trendy-background-ideas-cover.jpg?w=435&h=435&crop=1"; // put your background image URL here

  //   return Container(
  //     alignment: Alignment.center,
  //     decoration: BoxDecoration(
  //       image: DecorationImage(
  //         image: NetworkImage(bg),
  //         fit: BoxFit.cover,
  //       ),
  //     ),
  //     child: Center(
  //       child: _buildPanel(),
  //     ),
  //   );
  // }

  // Widget _buildPanel() {
  //   return Container(
  //     constraints: const BoxConstraints(maxWidth: 600),
  //     padding: const EdgeInsets.all(8),
  //     child: Column(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         _buildPasswordTextField(),
  //         _buildEmailTextField(),
  //         _buildLoginButton(),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildEmailTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: _emailCtrl,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          prefixIcon: const Icon(Icons.email),
          hintText: "Enter your email",
        ),
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.next,
        validator: (text){
          if (text!.isEmpty) {
            return "Email cannot be empty";
          }
          else if (EmailValidator.validate(text) == false) {
            return "Please enter a valid email";
          }
          return null;
        },
      ),
    );
  }

  final _passwordCtrl = TextEditingController();
  bool _hidePassword = true;

  Widget _buildPasswordTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: _passwordCtrl,
        obscureText: _hidePassword,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          prefixIcon: const Icon(Icons.key),
          hintText: "Enter your password",
          suffixIcon: IconButton(
            icon: Icon(
              _hidePassword ? Icons.visibility : Icons.visibility_off,
            ),
            onPressed: () {
              setState(() {
                _hidePassword = !_hidePassword;
              });
            },
          ),
        ),
        textInputAction: TextInputAction.done,
        validator: (text){
          if (text!.isEmpty) {
            return "Password cannot be empty";
          }
          else if (text.length < 6) {
            return "Password must be at least 6 characters";
          }
          return null;
        },
      ),
    );
  }

  Widget _buildLoginButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.maxFinite,
        child: FilledButton(
          onPressed: () {
            if(_formKey.currentState!.validate()){
              // Perform login action
            }
          },
          child: const Text("Login"),
        ),
      ),
    );
  }
}