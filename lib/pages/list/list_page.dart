import 'package:material_ui/material_ui.dart';
import 'goal_card.dart';
import 'month_text.dart';
class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Row(
              children: [ MonthText(month: 'December 2026',), 
            ]),
          ),
          const GoalCard(title: 'Be with this girl', date: '2023-10-01', description: 'Description for the first goal.', status: 'In Progress'),
          const GoalCard(title: 'Goal 2', date: '2023-10-02', description: 'Description for the second goal.', status: 'Completed'),
          const GoalCard(title: 'Goal 3', date: '2023-10-03', description: 'Description for the third goal.', status: 'Not Started'),
          const GoalCard(title: 'Goal 4', date: '2023-10-04', description: 'Description for the fourth goal.', status: 'In Progress'),
        ],
      )
    );
  }
}