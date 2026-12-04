import '../../app_theme.dart';
import 'package:material_ui/material_ui.dart';

class MainPrompt extends StatelessWidget {
  const MainPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 450,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 24,
                offset: Offset(0, 6),
              ),
            ],
            border: Border.all(color: Color(0x33E8ECF8)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 24,
              right: 8,
              top: 4,
              bottom: 4,
            ),
            child: Row(
              spacing: 10,
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: 'I want to...',
                      // helperText: '1/200',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: Color(0x99E8ECF8),
                      ),
                    ),
                  ),
                ),

              ElevatedButton(
                onPressed: () {
                  // Handle button press
                },
                style: ElevatedButton.styleFrom(
                  enabledMouseCursor: SystemMouseCursors.click,
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(12),
                ),
                child: const Icon(Icons.arrow_forward),
              ),
            ],
          ),
        ),
      ),
    );
  }
}