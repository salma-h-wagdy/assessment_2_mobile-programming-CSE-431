import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/theme/colors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/utils/permissions.dart';
import 'presentation/pages/signIn_Up.dart';
import 'presentation/pages/home_screen.dart';
import 'presentation/state_mgmt/auth_provider.dart';
import 'presentation/pages/checkin_details.dart';
import 'presentation/pages/add_checkin.dart';
import 'core/services/locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await requestLocationPermission();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthProvider())],
      child:
          //  return
          MaterialApp(
            title: 'Assessment 2',
            theme: ThemeData(colorScheme: theme),
            home: const SigninUp(),
            routes: {
              '/auth': (context) => const SigninUp(),
              '/home': (context) => const HomeScreen(),
              '/checkinDetails': (context) => const CheckinDetails(),
              '/addCheckIn': (context) => const AddCheckInPage(),
            },
            // Consumer<AuthProvider>(
            // builder: (context, authProvider, _) {
            // return
            // const SigninUp();
            // },
            // ),
          ),
    );
  }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

 
//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
       
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      
//         title: Text(widget.title),
//       ),
//       body: Center(
       
//         child: Column(
         
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//              Text('You have pushed the button this many times:',style: Theme.of(context).textTheme.headlineMedium,),
           
//           ],
//         ),
//       ),
//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: _incrementCounter,
//       //   tooltip: 'Increment',
//       //   child: const Icon(Icons.add),
//       // ),
//     );
//   }
// }
