// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'auth_wrapper.dart';
// import 'auth_service.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // ── Initialize Firebase ───────────────────────────────────────────
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   runApp(
//     MultiProvider(
//       providers: [
//         // Auth state is available app-wide
//         ChangeNotifierProvider(create: (_) => AuthService()),
//       ],
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Firebase Demo',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFFFF6D00), // Firebase orange
//           brightness: Brightness.light,
//         ),
//         useMaterial3: true,
//         inputDecorationTheme: InputDecorationTheme(
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         ),
//         cardTheme: CardThemeData(
//           elevation: 0,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//             side: BorderSide(color: Colors.grey.shade200),
//           ),
//         ),
//       ),
//       home: const AuthWrapper(),
//     );
//   }
// }
