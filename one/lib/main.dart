import 'package:flutter/material.dart';
import 'dart:ui';
import 'email_text_field.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: BackButton(),
          title: Text("SulavBook"),
          centerTitle: true,
        ),

        body: Stack(
          fit: StackFit.expand,
          children: [
            // Image.asset('assets/bg.jpg', fit: BoxFit.cover),
            // BackdropFilter(
            //   filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            //   child: Container(color: Colors.black.withOpacity(0)),
            // ),
            Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center, // center vertically
                crossAxisAlignment:
                    CrossAxisAlignment.center, // center horizontally
                children: [
                  Text("Sign In", style: TextStyle(fontSize: 32)),
                  SizedBox(height: 50), // space between text and TextField
                  SizedBox(width: 300, child: EmailTextField()),
                  SizedBox(height: 20), // space between text and TextField
                  SizedBox(
                    width: 300,
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock),
                        labelText: 'Password',
                        hintText: "Enter your Password",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Forgetten Password ?",
                    style: TextStyle(color: Colors.blueAccent),
                    textAlign: TextAlign.right,
                  ),

                  SizedBox(height: 40),
                  SizedBox(
                    width: 300,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.blue),
                      ),
                      child: Text(
                        "Sign In",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center, // center vertically
                    crossAxisAlignment:
                        CrossAxisAlignment.center, // center horizontally
                    children: [
                      Container(height: 1, width: 100, color: Colors.black),
                      SizedBox(child: Center(child: Text("OR")), width: 40),
                      Container(height: 1, width: 100, color: Colors.black),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
