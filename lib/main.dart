import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:safe_store/auth/loginscreen.dart';
import 'package:safe_store/auth/signupscreen.dart';
import 'package:safe_store/home/homescreen.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(SafeStore());
}

class SafeStore extends StatelessWidget {
  const SafeStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.green,
        scaffoldBackgroundColor: Colors.white,

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color.fromARGB(255, 9, 136, 13),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          labelStyle: TextStyle(color: Colors.black),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green),
          ),

          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green),
          ),
        ),
      ),
      home: Userloginornot(),
      // routes: {
      //   '/homescreen': (context) => HomeScreen(),
      //   '/loginscreen': (context) => LoginScreen(),
      //   '/signupscreen': (context) => SignUpscreen(),
      // },
    );
  }
}

class Userloginornot extends StatefulWidget {
  const Userloginornot({super.key});

  @override
  State<Userloginornot> createState() => _UserloginornotState();
}

class _UserloginornotState extends State<Userloginornot> {
  bool showlogin = true;

  @override
  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user == null) {
        setState(() {
          showlogin = true;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        return showlogin
            ? LoginScreen(
                onsignuptap: () {
                  setState(() {
                    showlogin = false;
                  });
                },
              )
            : SignUpscreen(
                onlogintap: () {
                  setState(() {
                    showlogin = true;
                  });
                },
              );
      },
    );
  }
}
