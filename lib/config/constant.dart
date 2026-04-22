import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:socail_media/view/create_post_screen.dart';
import 'package:socail_media/view/message_screen.dart';
import 'package:socail_media/view/profile_screen.dart';
import 'package:socail_media/view/search_screen.dart';
import 'package:socail_media/view/post_screen.dart';

List pages = [
  PostScreen(),
  SearchScreen(),
  CreatePostScreen(),
  MessageScreen(),
  ProfileScreen(),
];

var firebaseAuth = FirebaseAuth.instance;

var firebaseStorage = FirebaseStorage.instance;

var firebaseStore = FirebaseFirestore.instance;
