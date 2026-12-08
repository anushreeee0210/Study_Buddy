import 'package:flutter/material.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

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
                    'My Notes',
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
                      '+ Note',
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


              TextField(
                controller: searchController,

                decoration: InputDecoration(
                  hintText: '⌕ Search notes',

                  hintStyle: const TextStyle(
                    color: Color(0xFF8A91A5),
                    fontSize: 14,
                  ),

                  filled: true,
                  fillColor: Colors.white,

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 15,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),

                    borderSide: const BorderSide(
                      color: Color(0xFFDDE0E9),
                    ),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),

                    borderSide: const BorderSide(
                      color: Color(0xFFDDE0E9),
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),

                    borderSide: const BorderSide(
                      color: Color(0xFF6846E8),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),


              _noteCard(
                title: 'Microwave Engineering',
                description:
                'Propagation mechanisms, formulas and exam points...',
                tag: 'Engineering',
              ),

              const SizedBox(height: 10),

              _noteCard(
                title: 'Mobile Communication',
                description:
                'GSM / GPRS / EDGE architecture...',
                tag: 'Revision',
              ),

              const SizedBox(height: 10),

              _noteCard(
                title: 'MIS Quick Notes',
                description:
                'Important definitions and examples...',
                tag: 'Exam',
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _noteCard({
    required String title,
    required String description,
    required String tag,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(
        13,
        20,
        13,
        13,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(17),

        border: Border.all(
          color: const Color(0xFFE1E3EA),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF171923),
            ),
          ),

          const SizedBox(height: 14),

          Text(
            description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF70778A),
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 8,
            ),

            decoration: BoxDecoration(
              color: const Color(0xFFEEEEFF),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              tag,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5B5FEF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}