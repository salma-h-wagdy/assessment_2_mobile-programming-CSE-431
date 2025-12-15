import 'package:flutter/material.dart';
import '../../domain/usecase/checkin_usecases.dart';
import '../../data/model/checkinmodel.dart';
import '../../core/utils/permissions.dart';
import 'package:provider/provider.dart';
import '../../presentation/state_mgmt/auth_provider.dart';
import 'package:geocoding/geocoding.dart';
import '../../presentation/theme/colors.dart';

class AddCheckInPage extends StatefulWidget {
  const AddCheckInPage({super.key});

  @override
  State<AddCheckInPage> createState() => _AddCheckInPageState();
}

class _AddCheckInPageState extends State<AddCheckInPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  bool permissionGranted = permissionIsGranted() ;
  // Future <Placemark> coor =
  Future<Checkinmodel> currentAddress = getcurrentlocationAsCheckin();
  // String loc = formatAddress(getcurrentlocation() );


  @override
  Widget build(BuildContext context) {
      if(permissionGranted == false){
      return manualFill();
    } else {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Check-In',style: TextStyle(color: ThemeColors.onPrimaryColor),),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: FutureBuilder(future: currentAddress, builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else if (snapshot.hasData) {
          Checkinmodel placemark = snapshot.data!;
          // String loc = formatAddress(placemark);
          return autoFill(placemark);
        } else {
          return const Text('No location data available.');
        }
      },)
    );
  }
  }
  Widget autoFill(Checkinmodel loc) {
     return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            //autofill location
            Text('Current Location: ${loc.address}'),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final newCheckIn = Checkinmodel(
                  // id: ,
                  title: 'Auto-filled Check-In',
                  address: loc.address,
                  latitude: loc.latitude,
                  longitude: loc.longitude,
             
                );
                await addCheckIn(newCheckIn);
                if (mounted) {
                  Navigator.of(context).pushReplacementNamed('/home');
                }
              },
              child: const Text('Save Check-In'),
            ),
          ],
        ),
      );
    // );
  }
  

  Widget manualFill() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Check-In',style: TextStyle(color: ThemeColors.onPrimaryColor),),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: 
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: 
        Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: _addressController,
              decoration: const InputDecoration(labelText: 'Address'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final newCheckIn = Checkinmodel(
                  title: _titleController.text,
                  address: _addressController.text,
                );
                await addCheckIn(newCheckIn);
                if (mounted) {
                  Navigator.of(context).pushReplacementNamed('/home');
                }
              },
              child: const Text('Save Check-In'),
            ),
          ],
        ),
      ),
    );
  }
}