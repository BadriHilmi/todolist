import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:todolist/model/Users.dart';
import 'package:todolist/view/dashboard.dart';
import 'package:todolist/view/login_view.dart';
import 'package:todolist/view/register_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'src/settings/settings_controller.dart';
import 'src/settings/settings_service.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

//this is for test
// Email:bad@test.Com
// password: 123456
// https://65716d68d61ba6fcc0127ce0.mockapi.io/api/register

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settingsController = SettingsController(SettingsService());
  await settingsController.loadSettings();
  await Hive.initFlutter();
  Hive.registerAdapter(UserAdapter());
  Hive.registerAdapter(ToDoListAdapter());
  await Hive.openBox<User>('users');

  await Hive.openBox<ToDoList>('toDoLists');

  runApp(MyApp(settingsController: settingsController));

}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required SettingsController settingsController});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TODO List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
        textTheme: GoogleFonts.robotoSlabTextTheme(Theme.of(context).textTheme),
        iconTheme: const IconThemeData(color: Colors.orange),
        primaryIconTheme: const IconThemeData(color: Colors.amber),
      ),
      home: const LoginView(),
      routes: {
        '/login': (context) => const LoginView(),
        '/register': (context) => const RegisterView(),
        '/Dashboard': (context) => const DashboardView(),
      },
    );
  }
}
