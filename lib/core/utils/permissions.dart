import 'package:assessment_2/data/model/checkinmodel.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

//  final Location _locationService = Location(); 
Placemark? _currentPlacemark; 
  bool _permissionGranted = false;  
Future<void> requestPermissions() async {
  Map<Permission,PermissionStatus> statuses= await[
    Permission.location
    
  ].request();

}

Future<void> requestLocationPermission() async{
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return;
    }
  }
  if (permission == LocationPermission.deniedForever) {
    return;
  }
}

  // PermissionStatus st = await Permission.location.request();
  // if (st.isGranted){
  //   // setState((){
  //   //   Status 
  //   //   print("Location permission granted");
  //   // });
  //   _permissionGranted= true;
  //   getcurrentlocation();
  // }

  // if (st.isPermanentlyDenied){
  //   openAppSettings();
  // }
// }

Future<Placemark> getcurrentlocation() async{
  // if(!_permissionGranted){
  // await _checkPermissions();}
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high
  );
  return getAddressFromCoordinates(position.latitude, position.longitude);

}

Future<Checkinmodel> getcurrentlocationAsCheckin() async{
  if(!_permissionGranted){
  await checkPermissions();}
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high
  );
  Placemark placemark = await getAddressFromCoordinates(position.latitude, position.longitude);
  return Checkinmodel(
    title: placemark.name,
    address: placemark.street,
    note: 'Checked in at ${formatAddress(placemark)}',
    latitude: position.latitude,
    longitude: position.longitude
  );
}

bool permissionIsGranted() {
  return _permissionGranted;
}
Future<bool> checkPermissions() async {  
    // bool serviceEnabled;  
    LocationPermission permissionStatus;  
 
    // Check if location services are enabled  
    // serviceEnabled = await Geolocator.isLocationServiceEnabled();  
    // if (!serviceEnabled) {  
    //   // serviceEnabled = await  Geolocator.openLocationSettings();
    //   requestPermissions();
    //   if (!serviceEnabled) {  
    //     // setState(() {  
    //     //   _errorMessage = "Location services are disabled. Please enable them.";  
    //     // });  
    //     return  false;  
    //   }  
    // } 
    permissionStatus = await Geolocator.checkPermission();
    if (permissionStatus == LocationPermission.denied) {  
      permissionStatus = await Geolocator.requestPermission();  
      if (permissionStatus == LocationPermission.denied) {  
        // setState(() {  
        //   _errorMessage = "Location permissions are denied";  
        // });  
        _permissionGranted = false;
        return false;  
      }  
    }
    _permissionGranted = true;
    return true;
}  

String formatAddress(Placemark placemark) {
  return '${placemark.street}, ${placemark.locality}, ${placemark.administrativeArea}, ${placemark.postalCode}, ${placemark.country}';
}
 
 
Future<Placemark> getAddressFromCoordinates(double lat, double lng) async {  
  try {  
    // Get placemarks from coordinates (limit to 1 result)  
    final List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);  
    // return first placemark
    
    
 
    if (placemarks.isNotEmpty) {  
      // setState(() {  
        _currentPlacemark = placemarks.first;  
      // });  
    }
    //  else {  
    //   // setState(() {  
    //   //   _errorMessage = "No address found for these coordinates.";  
    //   // });  

    // }  
    if (_currentPlacemark != null) {  
      // return '${_currentPlacemark!.street}, ${_currentPlacemark!.locality}, ${_currentPlacemark!.administrativeArea}, ${_currentPlacemark!.postalCode}, ${_currentPlacemark!.country}';  
      return _currentPlacemark!;
    } else {  
      // return 'No address available';
      throw Exception('No address available');
    }
  } catch (e) {  
    // return 'Failed to fetch address: ${e.toString()}';
    throw Exception('Failed to fetch address: ${e.toString()}');

    // setState(() {  
    //   _errorMessage = "Failed to fetch address: ${e.toString()}";  
    // });  
  }  
}  
