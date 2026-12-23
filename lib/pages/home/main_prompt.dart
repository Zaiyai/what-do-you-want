import '../../app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:what_do_you_want/database/database_helper.dart';
import 'package:what_do_you_want/models/goal.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

// Generates a random v4 UUID (e.g., '110ec58a-a0f2-4ac4-8393-c866d813b8d1')

class MainPrompt extends StatefulWidget {
  const MainPrompt({super.key});

  @override
  State<MainPrompt> createState() => _MainPromptState();
}

class _MainPromptState extends State<MainPrompt> {
  final TextEditingController _descController = TextEditingController();

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  String randomId = uuid.v4();

  Goal getGoal() {

    return Goal(
      id: randomId,
      title: "Goal 1", // TODO: ADD AI TO AUTOMATICALLY CONFIGURE THIS
      description: _descController.text,
      status: "in_progress",
      createdAt: DateTime.now().millisecondsSinceEpoch,
      updatedAt: DateTime.now().millisecondsSinceEpoch
    );
  }

  Future<void> addGoal() async {
    Goal goal = getGoal();
    await DatabaseHelper.instance.insertGoal(goal);
  }

  Future<void> handleSubmission() async {
    await _handleSend();
    addGoal();
    
    _descController.clear();
    if (mounted) {
      FocusScope.of(context).unfocus();
    }
  }

  bool _isSending = false;

  Future<void> _handleSend() async {
    setState(() => _isSending = true);

    try {
      // TODO: Replace with actual network/database call (e.g., Supabase)
      await Future.delayed(const Duration(milliseconds: 750));
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
      }
    }
  }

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
                    controller: _descController,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => handleSubmission(),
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

              SendButton(onPressed: handleSubmission, isSending: _isSending)
            ],
          ),
        ),
      ),
    );
  }
}

class SendButton extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isSending;
  const SendButton({ super.key, required this.onPressed, required this.isSending });

  @override
  State<SendButton> createState() => _SendButtonState();
}

class _SendButtonState extends State<SendButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(
        enabledMouseCursor: SystemMouseCursors.click,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(12),
      ),
      child: widget.isSending ? 
        CircularProgressIndicator(color: Colors.white, strokeWidth: 1.0,) :
        Icon(Icons.arrow_forward),
    );
  }
}