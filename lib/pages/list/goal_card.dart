import 'package:material_ui/material_ui.dart';
import 'package:what_do_you_want/app_theme.dart';

class GoalCard extends StatefulWidget {
  final String title;
  final String date;
  final String description;
  final String status;

  const GoalCard({
    super.key,
    required this.title,
    required this.date,
    required this.description,
    required this.status,
  });

  @override
  State<GoalCard> createState() => _GoalCardState();
}

class _GoalCardState extends State<GoalCard> {
  bool isExpanded = false;

  void toggleCardExpanded() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        mouseCursor: SystemMouseCursors.click,
        onTap: () {
          toggleCardExpanded();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.surface),
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    widget.title.isNotEmpty ? widget.title : 'Empty Goal',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    widget.date.isNotEmpty ? widget.date : 'No Date',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 12,
                    ),
                  ),
                  const Spacer(),
                  isExpanded
                      ? Icon(Icons.keyboard_arrow_up, color: AppColors.primary)
                      : Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
                ],
              ),
              if (isExpanded) const SizedBox(height: 8),
              if (isExpanded) Container(
                padding: const EdgeInsets.only(left: 12),
                child: GestureDetector(
                  onTap: () {},
                  child: TextFormField(
                    initialValue: widget.description.isNotEmpty ? widget.description : 'No description provided.',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      border: UnderlineInputBorder(
                        borderSide:BorderSide(
                          color: AppColors.surface,
                          width: 1.5,
                        )
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(
                          color: AppColors.surface,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          color: AppColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ) 
                
              ),
            ],
          ),
        )
      ) 
    );
  }
}