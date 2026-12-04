import 'package:material_ui/material_ui.dart';
import 'package:what_do_you_want/app_theme.dart';

class MonthText extends StatelessWidget {
  final String month;
  const MonthText({ super.key, required this.month });

  @override
  Widget build(BuildContext context) {
    return Text(
      month,
      style: TextStyle(
        color: AppColors.text,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}