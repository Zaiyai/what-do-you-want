import 'package:material_ui/material_ui.dart';
import 'main_prompt.dart';
import 'package:what_do_you_want/app_theme.dart';
import 'package:what_do_you_want/database/database_helper.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Title(),
          const MainPrompt(),
        ],
      ),
    );
  }
}

class Title extends StatefulWidget{
  const Title({super.key});

  @override 
  TitleState createState() => TitleState();
}

class TitleState extends State<Title> {
  double whatOpacity = 0.0;
  double doOpacity = 0.0;
  double youOpacity = 0.0;
  double wantOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    animateTitle();
  }

  Future<void> animateTitle() async {
    if (!mounted) return;
    setState(() => whatOpacity = 1.0);
    
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => doOpacity = 1.0);

    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => youOpacity = 1.0);

    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => wantOpacity = 1.0);
  }
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      AnimatedOpacity(
        opacity: whatOpacity,
        duration: Duration(milliseconds: 300), // Animation duration
        child: Text(
            'What',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
        ),
      ),
      AnimatedOpacity(
        opacity: doOpacity,
        duration: Duration(milliseconds: 300), // Animation duration
        child: Text(
          'Do',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        )
      ),
      AnimatedOpacity(
        opacity: youOpacity,
        duration: Duration(milliseconds: 300), // Animation duration
        child: Text(
            'You',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
        ),
      ),
      AnimatedOpacity(
        opacity: wantOpacity,
        duration: Duration(milliseconds: 300), // Animation duration
        child: Text(
            'Want?',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
        ),
      ),
    ],
    );
  }
}