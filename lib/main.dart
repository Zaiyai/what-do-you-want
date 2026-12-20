import 'package:material_ui/material_ui.dart';
import 'app_theme.dart';
import 'sidebar.dart';
import 'pages/home/home_page.dart';
import 'pages/goals/goals_page.dart';
import 'pages/list/list_page.dart';
import 'pages/stats/stats_page.dart';
import 'pages/settings/settings_page.dart';
import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'dart:io';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'What do you want?',
      theme: buildAppTheme(),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'What do you want?'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isSidebarExpanded = true;
  int selectedIndex = 0;

  void toggleSidebar() {
    setState(() {
      isSidebarExpanded = !isSidebarExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            selectedIndex: selectedIndex,
            onItemSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            isExpanded: isSidebarExpanded,
            onToggle: toggleSidebar,
          ),
          Expanded(
            child: 
            switch (selectedIndex) {
              0 => const HomePage(),
              1 => const ListPage(),
              2 => const GoalsPage(),
              3 => const StatsPage(),
              4 => const SettingsPage(),
              _ => const HomePage(),
            },
          ),
        ],
      ),
    );
  }
}
