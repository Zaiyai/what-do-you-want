import 'package:material_ui/material_ui.dart';
import 'main_prompt.dart';
import 'package:what_do_you_want/app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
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
    );
  }
}