import 'package:flutter/material.dart';
import 'package:flutter_tasks_md/features/home/presentation/screens/welcome_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_tasks_md/features/tasks/domain/entities/task.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar Hive
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}
