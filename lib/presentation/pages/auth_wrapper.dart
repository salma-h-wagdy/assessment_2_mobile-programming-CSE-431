// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'signIn_Up.dart';
// import 'home_screen.dart';


// class AuthWrapper extends StatelessWidget {
//   const AuthWrapper({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Provider>(
//       builder: (context, authProvider, _) {
//         if (Provider.currentUser != null) {
//           // User is logged in :D
//           return const HomeScreen();
//         } else {
//           // User is not logged in :<
//           return const SigninUp();
//         }
//       },
//     );
//   }
// }

