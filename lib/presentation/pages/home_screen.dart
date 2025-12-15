import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../presentation/state_mgmt/auth_provider.dart';
import '../../presentation/theme/colors.dart';
import '../../domain/usecase/checkin_usecases.dart';
import '../../data/model/checkinmodel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  
  Widget build(BuildContext context) {
    // final currentUser = context.read<AuthProvider>().currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Check-Ins' , style: TextStyle(color: ThemeColors.onPrimaryColor),),
          backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().signOut();
              if (mounted) {
                Navigator.of(context).pushReplacementNamed('/auth');
              }
            },
          ),
        ],
      ),
      body: Center(
        child: FutureBuilder<List<Checkinmodel>>(
          future: fetchCheckIns(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }
            final checkIns = snapshot.data ?? [];
            if (checkIns.isEmpty) {
              return const Text('No check-ins available.');
            }
            return ListView.builder(
              itemCount: checkIns.length,
              itemBuilder: (context, index) {
                final checkIn = checkIns[index];
                return ListTile(
                  title: Text(checkIn.title ?? 'No Title'),
                  subtitle: Text(checkIn.address ?? 'No Address'),
                  onTap: () {
                   Navigator.of(context).pushReplacementNamed(
                      '/checkinDetails',
                      arguments: checkIn.id,
                    );
                    if (!mounted) return;
                    setState(() {
                      
                    });
                  },
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.of(context).pushNamed('/addCheckIn');
          if (!mounted) return;
          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
            
//           ],
//         ),
//       ),
//     );
//   }
// }
