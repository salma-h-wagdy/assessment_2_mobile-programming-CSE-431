import '../../data/model/checkinmodel.dart';
import '../../data/repo impl/repo_impl.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'dart:async';

import'../../core/services/locator.dart';

Future<void> addCheckIn(Checkinmodel checkin) async{
  RepoImpl repo = getRepoInstance();
  await repo.addCheckIn(checkin);
}

Future<List<Checkinmodel>> fetchCheckIns() async{
  RepoImpl repo = getRepoInstance();
  return await repo.fetchCheckIns();
}

Future<void> deleteCheckIn(String docId) async{
  RepoImpl repo = getRepoInstance();
  await repo.deleteCheckIn(docId);
}

Future<Checkinmodel?> fetchCheckinDetails(String docId) async{
  RepoImpl repo = getRepoInstance();
  return await repo.fetchCheckinDetails(docId);
}


