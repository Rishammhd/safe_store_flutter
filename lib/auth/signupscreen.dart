import 'package:flutter/material.dart';
import 'package:safe_store/auth/emailvalidation.dart';
import 'package:safe_store/service/authhelper.dart';
import 'package:safe_store/utils/fluttertoast.dart';

class SignUpscreen extends StatefulWidget {
  final VoidCallback onlogintap;
  const SignUpscreen({super.key, required this.onlogintap});

  @override
  State<SignUpscreen> createState() => _SignUpscreenState();
}

class _SignUpscreenState extends State<SignUpscreen> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmpassword = TextEditingController();
  bool _isvisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Form(
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Padding(
                padding: EdgeInsets.only(top: 180, left: 10),
                child: Text(
                  "SignUp",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    fontSize: 30,
                    color: Colors.green.shade800,
                  ),
                ),
              ),
              SizedBox(height: 20),
              // EMAIL
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _email,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Enter your email",
                  ),
                  validator: (value) {
                    return isvalidEmail(value ?? "");
                  },
                ),
              ),
              SizedBox(height: 10),
              // PASSWORD
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  obscureText: _isvisible,
                  controller: _password,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Password",
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "password required";
                    }
                    if (value.length < 6) {
                      return "min 6 charcters required";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 10),
              // CONFIRM PASSWORD
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  obscureText: _isvisible,
                  controller: _confirmpassword,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Confirm Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isvisible ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _isvisible = !_isvisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "re enter the password";
                    }
                    if (value != _password.text) {
                      return "password doesnt match";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 15),
              // Signup BUTTON
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        try {
                          await Authhelper.createaccount(
                            _email.text,
                            _password.text,
                          );

                          Message().showmessage(message: "Account created");
                        } catch (e) {
                          Message().showmessage(message: e.toString());
                        }
                      }
                    },
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.zero,
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll(Colors.green),
                    ),
                    child: Text(
                      "SignUp",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              // SIGNUP
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?"),
                  TextButton(
                    onPressed: () {
                      widget.onlogintap();
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(color: Colors.indigo),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
