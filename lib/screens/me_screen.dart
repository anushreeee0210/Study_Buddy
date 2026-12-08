import 'package:flutter/material.dart';

class MeScreen extends StatelessWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),

          child: Column(
            children: [

              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFFE7E7FF),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    'A',
                    style: TextStyle(
                      fontSize: 30,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Anushree Pandey',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 3),

              const Text(
                'Student • StudyBuddy',
                style: TextStyle(
                  fontSize: 10,
                  color: Color(0xFF70778A),
                ),
              ),

              const SizedBox(height: 28),

              _menuItem(
                icon: Icons.person,
                title: 'Edit profile',
              ),

              const SizedBox(height: 9),

              _menuItem(
                icon: Icons.track_changes,
                title: 'Study goals',
              ),

              const SizedBox(height: 9),

              _menuItem(
                icon: Icons.notifications,
                title: 'Notifications',
              ),

              const SizedBox(height: 9),

              _menuItem(
                icon: Icons.settings_outlined,
                title: 'Settings',
              ),

              const SizedBox(height: 9),

              _menuItem(
                icon: Icons.logout,
                title: 'Log out',
                isLogout: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    bool isLogout = false,
  }) {
    return Container(
      height: 54,
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE1E3EA),
        ),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            size: 18,
            color: isLogout
                ? Colors.redAccent
                : const Color(0xFF5B378F),
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isLogout
                    ? Colors.redAccent
                    : const Color(0xFF171923),
              ),
            ),
          ),

          if (!isLogout)
            const Icon(
              Icons.chevron_right,
              size: 17,
            ),
        ],
      ),
    );
  }
}