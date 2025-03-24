import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';

import 'package:cloud_firestore/cloud_firestore.dart';


class FireStore {

// final DatabaseReference dbRef = FirebaseDatabase.instance.ref();

  static Future<void> sent_data() async {
    final db = FirebaseFirestore.instance;
    db.collection('users').doc('42142').set({
      'course.sem':'6',
    },SetOptions(merge: true));
  }
  
  static Future<void> get_data() async {
    final db = FirebaseFirestore.instance; 
    QuerySnapshot data = await db.collection('users').get();

     for ( var i in  data.docs){
        print(i.data());
     }
  }

  static Future<void> get_data_2() async {
    final db = FirebaseFirestore.instance; 
    DocumentSnapshot data = await db.collection('users').doc('42142').get();

   if (data.exists){
      print(data.data());
   }
  }

  static Future<void> update_data() async {
    final db = FirebaseFirestore.instance;
    db.collection('users').doc('42142').update({
      'batch':'2022-2026',
    });
  }

   static Future<void> update_data_2() async {
    final db = FirebaseFirestore.instance;
    db.collection('users').doc('42142').update({
      'batch':'2022-2026',
      'course.sem':'6',
      'course.name':'B.Tech',
    });
  }
  
  static Future<void> delete() async {
    final db = FirebaseFirestore.instance;
    db.collection('users').doc('11').delete();
  }
}