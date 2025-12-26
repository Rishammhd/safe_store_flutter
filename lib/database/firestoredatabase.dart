import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseHelper {
  static final _firebase = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  //Userpersonaldetails

  static CollectionReference<Map<String, dynamic>> userdata() {
    final uid = _auth.currentUser!.uid;

    return _firebase.collection('users').doc(uid).collection('personaldetails');
  }

  //GET USERDATA
  static Stream<QuerySnapshot<Map<String, dynamic>>> getuserdata() {
    return userdata().orderBy('createdat', descending: true).snapshots();
  }

  //CREATE
  static Future<void> adduserdata({
    required String username,
    required String phonenumber,
    required String email,
    required String imageurl,
  }) async {
    await userdata().add({
      'username': username,

      "phonenumber": phonenumber,
      "email": email,
      "image": imageurl,
      "createdat": FieldValue.serverTimestamp(),
    });
  }

  //UPDATE
  static Future<void> updatedata({
    required String id,
    required String username,
    required String phonenumber,
    required String email,
    required String imageurl,
  }) async {
    await userdata().doc(id).update({
      'username': username,

      "phonenumber": phonenumber,
      "email": email,
      "image": imageurl,
    });
  }

  static Future<void> deletedata(String id) async {
    await userdata().doc(id).delete();
  }
}
