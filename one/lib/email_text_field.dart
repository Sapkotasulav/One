import 'package:flutter/material.dart';

class EmailTextField extends StatefulWidget {
  const EmailTextField({Key? key}) : super(key: key);

  @override
  _EmailTextFieldState createState() => _EmailTextFieldState();
}

class _EmailTextFieldState extends State<EmailTextField> {
  final TextEditingController _controller = TextEditingController();
  bool _isGmail = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final text = _controller.text;
      final endsWithGmail = text.toLowerCase().endsWith('@gmail.com');
      if (endsWithGmail != _isGmail) {
        setState(() {
          _isGmail = endsWithGmail;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.mail),
        labelText: 'Email Id',
        hintText: "Enter your email address",
        border: OutlineInputBorder(
          borderSide: BorderSide(color: _isGmail ? Colors.green : Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: _isGmail
                ? Colors.green
                : Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}
