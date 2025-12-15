import 'package:firebase_database/firebase_database.dart';
import 'dart:async';
import '../model/checkinmodel.dart';
import '../../domain/repo/repo.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

class RepoImpl implements Repo {
   final FirebaseDatabase firebaseDb;
  // final FirebaseFirestore firebaseDb;

  RepoImpl({required this.firebaseDb});

  @override
  Future<void> addCheckIn(Checkinmodel checkin) async {
    DatabaseReference ref = firebaseDb.ref().child('checkins').push();
    // CollectionReference ref = firebaseDb.collection('checkins');
    await ref.set(checkin.toFirebaseMap());
  }
  @override
  Future<List<Checkinmodel>> fetchCheckIns() async {
    // CollectionReference ref = firebaseDb.collection('checkins');
    // QuerySnapshot snapshot = await ref.get();
    DatabaseReference ref = firebaseDb.ref().child('checkins');
    DatabaseEvent event = await ref.once();

    List<Checkinmodel> checkins = [];
    if (event.snapshot.value != null) {
      final data = event.snapshot.value as Map<dynamic, dynamic>;
      data.forEach((key, value) {
        final checkin = Checkinmodel.fromFirebaseMap(Map<String, dynamic>.from(value));
        checkin.id = key;
        checkins.add(checkin);
      });

    }
    return checkins;
  }

  @override
  Future<Checkinmodel?> fetchCheckinDetails(String docId) async {
   
    DatabaseReference ref = firebaseDb.ref().child('checkins/$docId');
    DatabaseEvent event = await ref.once();
    if (event.snapshot.value == null) {
      return null;
    }
    final data = event.snapshot.value as Map<dynamic, dynamic>;
    final checkin = Checkinmodel.fromFirebaseMap(Map<String, dynamic>.from(data));
    checkin.id = docId; 
    return checkin;
  }

  @override
  Future<void> deleteCheckIn(String docId) async {
    DatabaseReference ref = firebaseDb.ref().child('checkins/$docId');
    await ref.remove();
  }
}
