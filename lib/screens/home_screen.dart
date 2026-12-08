import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ---------------- HEADER ----------------

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        'Good morning',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF70778A),
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Row(
                        children: [

                          Text(
                            'Anushreeeee',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF171923),
                            ),
                          ),

                          SizedBox(width: 8),

                          Text(
                            '👋',
                            style: TextStyle(
                              fontSize: 19,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Profile Circle
                  Container(
                    width: 42,
                    height: 42,

                    decoration: const BoxDecoration(
                      color: Color(0xFFE7E7FF),
                      shape: BoxShape.circle,
                    ),

                    child: const Center(
                      child: Text(
                        'A',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF171923),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ---------------- FOCUS CARD ----------------

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),

                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,

                    colors: [
                      Color(0xFF5B5FEF),
                      Color(0xFF7C35ED),
                    ],
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Today's focus",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      '2h 30m',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Keep your momentum going.',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // ---------------- STAT CARDS ----------------

              Row(
                children: [

                  Expanded(
                    child: Container(
                      height: 80,

                      padding: const EdgeInsets.all(13),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(17),

                        border: Border.all(
                          color: const Color(0xFFE2E4EC),
                        ),
                      ),

                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            '6',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 3),

                          Text(
                            'Tasks left',
                            style: TextStyle(
                              fontSize: 9,
                              color: Color(0xFF70778A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Container(
                      height: 80,

                      padding: const EdgeInsets.all(13),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(17),

                        border: Border.all(
                          color: Color(0xFFE2E4EC),
                        ),
                      ),

                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            '75%',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 3),

                          Text(
                            'Weekly goal',
                            style: TextStyle(
                              fontSize: 9,
                              color: Color(0xFF70778A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // ---------------- TODAY'S TASKS ----------------

              const Text(
                "Today's tasks",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF171923),
                ),
              ),

              const SizedBox(height: 10),

              // Task 1
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 14,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(17),

                  border: Border.all(
                    color: const Color(0xFFE2E4EC),
                  ),
                ),

                child: Row(
                  children: [

                    // Empty checkbox
                    Container(
                      width: 21,
                      height: 21,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),

                        border: Border.all(
                          color: const Color(0xFFC6CBD9),
                          width: 2,
                        ),
                      ),
                    ),

                    const SizedBox(width: 11),

                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Microwave assignment',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Due today • High priority',
                          style: TextStyle(
                            fontSize: 8,
                            color: Color(0xFF70778A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 9),

              // Task 2
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 14,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(17),

                  border: Border.all(
                    color: const Color(0xFFE2E4EC),
                  ),
                ),

                child: Row(
                  children: [

                    // Completed checkbox
                    Container(
                      width: 21,
                      height: 21,

                      decoration: BoxDecoration(
                        color: const Color(0xFF20C568),
                        borderRadius: BorderRadius.circular(6),
                      ),

                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),

                    const SizedBox(width: 11),

                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Review Mobile Comm.',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Completed',
                          style: TextStyle(
                            fontSize: 8,
                            color: Color(0xFF70778A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}