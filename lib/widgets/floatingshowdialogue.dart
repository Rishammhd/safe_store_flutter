import 'package:flutter/material.dart';
import 'package:safe_store/auth/emailvalidation.dart';
import 'package:safe_store/database/firestoredatabase.dart';
import 'package:safe_store/utils/fluttertoast.dart';

void openmodalsheet(
  BuildContext context, {
  String? id,
  String? username,
  String? phonenumber,
  String? email,
  String? imageurl,
}) {
  final TextEditingController usernamecontroller = TextEditingController(
    text: username,
  );
  final TextEditingController phonenumbercontroller = TextEditingController(
    text: phonenumber,
  );
  final TextEditingController emailcontroller = TextEditingController(
    text: email,
  );
  final TextEditingController imageurlcontroller = TextEditingController(
    text: imageurl,
  );

  final _formkey = GlobalKey<FormState>();
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,

    isDismissible: false,

    // shape: RoundedRectangleBorder(
    //   borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(16)),
    // ),
    builder: (context) {
      return SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        width: MediaQuery.of(context).size.width * 0.9,
        child: SingleChildScrollView(
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                //TITLE AND ICONCLOSE BUTTON
                Container(
                  width: double.infinity,
                  height: 60,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  color: Colors.green,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        id == null ? "Add Data" : 'Edit Data',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 25,
                          color: Colors.white,
                        ),
                      ),
                      //ICONBUTTONCLOSE
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        tooltip: "Close",

                        padding: EdgeInsets.zero,
                        icon: Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                //UsernAME
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: usernamecontroller,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter your username";
                      }
                      if (!RegExp(r'^[a-zA-Z]+$').hasMatch((value))) {
                        return "only letters allowed";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: "Username",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                //PHONE
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Phone number",
                      border: OutlineInputBorder(),
                    ),
                    controller: phonenumbercontroller,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.length != 10) {
                        return 'please enter 10 digit valid number';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 10),
                //EMAIL
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    decoration: InputDecoration(hintText: "Email"),
                    controller: emailcontroller,
                    validator: (value) {
                      return isvalidEmail(value ?? "");
                    },
                  ),
                ),
                SizedBox(height: 10),
                //IMAGEURL
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: imageurlcontroller,
                    decoration: InputDecoration(hintText: "Image Url"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter the url";
                      }
                      try {
                        final uri = Uri.parse(value);
                        if (!uri.isAbsolute) {
                          return 'Please enter a valid url';
                        }
                      } catch (e) {
                        return "please enter a valid url";
                      }

                      return null;
                    },
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        if (id == null) {
                          await FirebaseHelper.adduserdata(
                            username: usernamecontroller.text.trim(),
                            phonenumber: phonenumbercontroller.text.trim(),
                            email: emailcontroller.text.trim(),
                            imageurl: imageurlcontroller.text.trim(),
                          ).then((value) {
                            Message().showmessage(message: "succefully added");
                          });
                        } else {
                          await FirebaseHelper.updatedata(
                            id: id,
                            username: usernamecontroller.text.trim(),
                            phonenumber: phonenumbercontroller.text.trim(),
                            email: emailcontroller.text.trim(),
                            imageurl: imageurlcontroller.text.trim(),
                          ).then((value) {
                            Message().showmessage(message: "succefully added");
                          });
                        }
                        Navigator.pop(context);
                      }
                    },

                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        const Color.fromARGB(255, 22, 128, 25),
                      ),
                    ),
                    child: Text(
                      id == null ? "Add Details" : "Save",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
