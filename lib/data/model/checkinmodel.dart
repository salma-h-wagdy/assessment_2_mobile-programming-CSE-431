class Checkinmodel {
  String? id;
  String? title;
  String? note;
  String? address;
  double? latitude;
  double? longitude;

  Checkinmodel({
    this.id,
    this.title,
    this.note,
    this.address,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toFirebaseMap() {
    return {
      'id': id,
      'title': title,
      'note': note,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
     
    };
  }

  factory Checkinmodel.fromFirebaseMap(Map<String, dynamic> map) {
    return Checkinmodel(
      id: map['id'],
      title: map['title'],
      note: map['note'],
      address: map['address'],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  } 
  // Map <String, dynamic> toMap() {
  //   return Checkinmodel(
  //     id: map['id'],
  //     title: map['title'],
  //     note: map['note'],
  //     address: map['address'],
  //     latitude: map['latitude'],
  //     longitude: map['longitude'],
  //   );
  // }
}
