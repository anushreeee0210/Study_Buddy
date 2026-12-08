import 'package:flutter/material.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    'Tasks',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF171923),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 9,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFF6846E8),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: const Text(
                      '+ Add',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),


              Row(
                children: [

                  _filterButton(
                    title: 'Today',
                    index: 0,
                  ),

                  const SizedBox(width: 8),

                  _filterButton(
                    title: 'Upcoming',
                    index: 1,
                  ),

                  const SizedBox(width: 8),

                  _filterButton(
                    title: 'Done',
                    index: 2,
                  ),
                ],
              ),

              const SizedBox(height: 15),




              _taskCard(
                title: 'Microwave assignment',
                subtitle: 'Today • 6:00 PM',
                priority: 'High',
                completed: false,
              ),

              const SizedBox(height: 9),

              _taskCard(
                title: 'Prepare MIS notes',
                subtitle: 'Tomorrow • 8:00 AM',
                priority: '',
                completed: false,
              ),

              const SizedBox(height: 9),

              _taskCard(
                title: 'Mobile Communication lab',
                subtitle: 'Completed',
                priority: '',
                completed: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterButton({
    required String title,
    required int index,
  }) {
    final bool isSelected = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 9,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFEEEEFF)
              : Colors.white,

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : const Color(0xFFE1E3EA),
          ),
        ),

        child: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected
                ? FontWeight.bold
                : FontWeight.w500,

            color: isSelected
                ? const Color(0xFF5B5FEF)
                : const Color(0xFF70778A),
          ),
        ),
      ),
    );
  }


  Widget _taskCard({
    required String title,
    required String subtitle,
    required String priority,
    required bool completed,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 16,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(17),

        border: Border.all(
          color: const Color(0xFFE1E3EA),
        ),
      ),

      child: Row(
        children: [


          Container(
            width: 21,
            height: 21,

            decoration: BoxDecoration(
              color: completed
                  ? const Color(0xFF20C568)
                  : Colors.transparent,

              borderRadius: BorderRadius.circular(6),

              border: completed
                  ? null
                  : Border.all(
                color: const Color(0xFFC7CBD8),
                width: 2,
              ),
            ),

            child: completed
                ? const Icon(
              Icons.check,
              size: 14,
              color: Colors.white,
            )
                : null,
          ),

          const SizedBox(width: 11),


          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF171923),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 8,
                    color: Color(0xFF70778A),
                  ),
                ),
              ],
            ),
          ),


          if (priority.isNotEmpty)
            Text(
              priority,
              style: const TextStyle(
                fontSize: 9,
                color: Colors.redAccent,
              ),
            ),
        ],
      ),
    );
  }
}