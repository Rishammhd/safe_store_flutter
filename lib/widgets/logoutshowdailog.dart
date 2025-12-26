import 'package:flutter/material.dart';
import 'package:safe_store/service/authhelper.dart';
import 'package:safe_store/utils/fluttertoast.dart';

Future<void> logoutdailog(BuildContext context) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        title: Text("Logout"),
        content: Text("Are you Sure?"),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await Authhelper.logout();
              Message().showmessage(message: "succefully loogedout");
            },
            child: Text("Logout"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancel"),
          ),
        ],
      );
    },
  );
}
