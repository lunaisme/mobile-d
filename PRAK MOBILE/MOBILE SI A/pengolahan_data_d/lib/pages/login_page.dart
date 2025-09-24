import 'dart:developer';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();
  bool isLoginSuccess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _usernameField(),
            _passField(),
            _btnLogin(context)
          ],
        )
      ),
    );
  }

  Widget _usernameField(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: usernameC,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          hintText: "Username. . .",
          hintStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10))
          ),
          fillColor: Colors.blueGrey,
          filled: true
        ),
      ),
    );
  }

  Widget _passField(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: passwordC,
        obscureText: true,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold
        ),
        decoration: InputDecoration(
          hintText: "Password. . .",
          hintStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10))
          ),
          fillColor: Colors.blueGrey,
          filled: true
        ),
      ),
    );
  }

  Widget _btnLogin(BuildContext context){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: (){
          _login(context);
        }, 
        style: ElevatedButton.styleFrom(
          backgroundColor: (isLoginSuccess) ? Colors.blueGrey : Colors.red,
        ),
        child: Text(
          "LOGIN", 
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }

  void _login(BuildContext context){
    log("LOGIN");
    String username, password;
    String text = "";
    username = usernameC.text.trim();
    password = passwordC.text.trim();
    log("Username : $username");
    log("Password : $password");
    // trim() : "   habib  " -> "habib"
    if(username == "habib" && password == "habib123"){
      //login berhasil
      setState(() {
        text = "Login Berhasil";
        isLoginSuccess = true;
      });
    }
    else{
      //login gagal
      setState(() {
        text = "Login Gagal";
        isLoginSuccess = false;
      });
    }
    SnackBar snackBar = SnackBar(
      content: Text(
        text, 
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      backgroundColor: (isLoginSuccess) ? Colors.green : Colors.red,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
