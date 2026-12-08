import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 25, 18, 0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Progress',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF171923),
                ),
              ),

              const SizedBox(height: 3),

              const Text(
                'This week',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF70778A),
                ),
              ),

              const SizedBox(height: 15),


              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  18,
                  17,
                  18,
                  18,
                ),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),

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
                      'STUDY TIME',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      '8h 45m',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),

                      child: LinearProgressIndicator(
                        value: 0.75,

                        minHeight: 8,

                        backgroundColor: Colors.white.withOpacity(0.25),

                        valueColor:
                        const AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 17),


              const Text(
                'Weekly study hours',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF171923),
                ),
              ),

              const SizedBox(height: 10),

              Container(
                height: 119,
                width: double.infinity,

                padding: const EdgeInsets.fromLTRB(
                  12,
                  18,
                  12,
                  12,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(17),

                  border: Border.all(
                    color: const Color(0xFFE1E3EA),
                  ),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,

                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

                  children: [

                    _bar(height: 42),
                    _bar(height: 61),
                    _bar(height: 33),
                    _bar(height: 77),
                    _bar(height: 55),
                    _bar(height: 67),
                    _bar(height: 38),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      value: '24',
                      label: 'Tasks done',
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _statCard(
                      value: '5 days',
                      label: 'Study streak',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _bar({
    required double height,
  }) {
    return Container(
      width: 32,
      height: height,

      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(7),
          topRight: Radius.circular(7),
        ),

        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,

          colors: [
            Color(0xFF7377F5),
            Color(0xFFB8BAFF),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required String value,
    required String label,
  }) {
    return Container(
      height: 72,

      padding: const EdgeInsets.fromLTRB(
        13,
        12,
        13,
        10,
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
            value,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF171923),
            ),
          ),

          const SizedBox(height: 3),

          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF70778A),
            ),
          ),
        ],
      ),
    );
  }
}