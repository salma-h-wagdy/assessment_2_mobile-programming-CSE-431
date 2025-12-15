import 'package:flutter/material.dart';
import '../../domain/usecase/checkin_usecases.dart';
import '../../data/model/checkinmodel.dart';

import 'package:provider/provider.dart';
import '../../presentation/state_mgmt/auth_provider.dart';
import '../../presentation/theme/colors.dart';

class CheckinDetails extends StatefulWidget {
  const CheckinDetails({super.key});

  @override
  State<CheckinDetails> createState() => _CheckinDetailsState();
}

class _CheckinDetailsState extends State<CheckinDetails> {
  Future<void> _handleDeleteCheckIn(String? id) async {
    if (id == null || id.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid check-in ID.')));
      return;
    }
    // final confirmed = await showDialog<bool>(
    //   context: context,
    //   builder: (ctx) => AlertDialog(
    //     title: const Text('Delete check-in?'),
    //     content: const Text('This action cannot be undone.'),
    //     actions: [
    //       TextButton(
    //         onPressed: () => Navigator.pop(ctx, false),
    //         child: const Text('Cancel'),
    //       ),
    //       TextButton(
    //         onPressed: () => Navigator.pop(ctx, true),
    //         child: const Text('Delete'),
    //       ),
    //     ],
    //   ),
    // );
    // if (confirmed != true) return;

    await deleteCheckIn(id);
    if (!mounted) return;
    // Navigator.pop(context, true);
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    // final currentUser = context.read<AuthProvider>().currentUser;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Check-In Details',
          style: TextStyle(color: ThemeColors.onPrimaryColor),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: ThemeColors.onPrimaryColor),
          onPressed: () {
            Navigator.of(context).pushReplacementNamed('/home');
          },
        ),
      ),
      body: FutureBuilder<Checkinmodel?>(
        future: fetchCheckinDetails(
          ModalRoute.of(context)!.settings.arguments as String,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Title: ${snapshot.data?.title ?? 'N/A'}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 10),
                Text(
                  'Note: ${snapshot.data?.note ?? 'N/A'}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 10),
                Text(
                  'Address: ${snapshot.data?.address ?? 'N/A'}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 10),
                Text(
                  'Latitude: ${snapshot.data?.latitude ?? 'N/A'}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 10),
                Text(
                  'Longitude: ${snapshot.data?.longitude ?? 'N/A'}',
                  style: const TextStyle(fontSize: 18),
                ),
                ElevatedButton(
                  onPressed: () => _handleDeleteCheckIn(snapshot.data?.id),
                  child: const Text('Delete'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
