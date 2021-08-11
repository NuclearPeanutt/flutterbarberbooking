
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_barber_booking/model/image_model.dart';
import 'package:flutter_barber_booking/model/user_model.dart';

Future<List<ImageModel>> getLookbook() async{
  List<ImageModel>result = new List<ImageModel>.empty(growable: true);
  CollectionReference bannerRef =
  FirebaseFirestore.instance.collection('Lookbook');
  QuerySnapshot snapshot = await bannerRef.get();
  snapshot.docs.forEach((element) {
    result.add(ImageModel.fromJson(element.data() as Map<String,dynamic> ));

  });
  return result;
  //empty ibject

}