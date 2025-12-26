import 'package:flutter/material.dart';
import 'package:safe_store/auth/emailvalidation.dart';
import 'package:safe_store/service/authhelper.dart';
import 'package:safe_store/utils/fluttertoast.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback onsignuptap;
  const LoginScreen({super.key, required this.onsignuptap});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _isobsecure = true;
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
                // login text
                child: Text(
                  "Login",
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
                    labelText: "Email",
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
                  obscureText: _isobsecure,
                  controller: _password,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isobsecure ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _isobsecure = !_isobsecure;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter the password";
                    }

                    return null;
                  },
                ),
              ),
              SizedBox(height: 15),
              // LOGIN BUTTON
              Center(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.9,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        await Authhelper.login(
                          _email.text,
                          _password.text,
                        ).then((value) {
                          if (value == "login succeful") {
                            Message().showmessage(message: "Login successful");
                          } else {
                            Message().showmessage(
                              message: "email or passord is wrong",
                            );
                          }
                        });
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
                    child: Text("Login", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
              // SIGNUP
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      widget.onsignuptap();
                    },
                    child: Text(
                      "SignUp",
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
