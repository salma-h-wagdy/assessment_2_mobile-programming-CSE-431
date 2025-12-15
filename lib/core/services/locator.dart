import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/repo impl/repo_impl.dart';
import 'package:firebase_database/firebase_database.dart';


final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<FirebaseDatabase>(() => FirebaseDatabase.instance);
  locator.registerLazySingleton<RepoImpl>(() => RepoImpl(firebaseDb: locator<FirebaseDatabase>()));
}


RepoImpl getRepoInstance() {
  return locator<RepoImpl>();
}
