import 'package:material_ui/material_ui.dart';
import 'goal_card.dart';
import 'month_text.dart';
import 'package:what_do_you_want/database/database_helper.dart';
import 'package:what_do_you_want/models/goal.dart';
import 'package:intl/intl.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});
  @override
  State<ListPage> createState() => ListPageState();
}
class ListPageState extends State<ListPage> {
  List<Goal> goals = [];
  
  @override
  void initState() {
    super.initState();
    getGoals();
  }

  Future<void> getGoals() async {
    final fetchedGoals = await DatabaseHelper.instance.goals();

    if (!mounted) return;

    setState(() { 
      goals = fetchedGoals;
    });
  }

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
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: goals.length,
            itemBuilder: (context, index) {
              final goal = goals[index];

              return GoalCard(
                title: goal.title,
                date: DateFormat('MM-dd-yyyy').format(DateTime.fromMillisecondsSinceEpoch(goal.createdAt)),
                description: goal.description,
                status: 'In Progress',
              );
            },
          )
        ],
      )
    );
  }
}