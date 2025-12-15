import '../../data/model/checkinmodel.dart';
class Repo{


  Future<void> addCheckIn(Checkinmodel checkin) async{}  
  Future<List<Checkinmodel>> fetchCheckIns() async{
    return [];
  }
  Future<void> deleteCheckIn(String docId) async{}
  Future<Checkinmodel?> fetchCheckinDetails(String docId) async{
    return null;
  }
}