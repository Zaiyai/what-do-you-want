import 'package:material_ui/material_ui.dart';
import 'app_theme.dart';
import 'sidebar.dart';
import 'main_prompt.dart';

void main() {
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
            child: Center(
              child: Column(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'What do you want?',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const MainPrompt(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
