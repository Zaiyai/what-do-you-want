import 'package:material_ui/material_ui.dart';
import '../home/main_prompt.dart';
import 'package:what_do_you_want/app_theme.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Goals',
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