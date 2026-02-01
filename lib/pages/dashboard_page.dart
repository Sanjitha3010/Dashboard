import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Enterprise Color Palette
    const Color primaryColor = Colors.deepPurple;
    const Color backgroundColor = Colors.white;
    const Color cardColor = Colors.white;
    const Color borderColor = Color(0xFFE0E0E0); // Light grey for subtle borders
    const Color textPrimary = Color(0xFF212121); // Almost black for readability
    const Color textSecondary = Color(0xFF757575); // Grey for labels

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Edu-Vision Dashboard',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: primaryColor),
              accountName: Text(
                'Admin User',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: Text(
                'admin@eduvision.edu',
                style: TextStyle(color: Colors.white70),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text('A', style: TextStyle(fontSize: 24, color: primaryColor)),
              ),
            ),
            _buildDrawerItem(icon: LucideIcons.layoutDashboard, title: 'Overview', isActive: true),
            _buildDrawerItem(icon: LucideIcons.graduationCap, title: 'Students'),
            _buildDrawerItem(icon: LucideIcons.users, title: 'Teachers'),
            _buildDrawerItem(icon: LucideIcons.calendarCheck, title: 'Attendance'),
            const Divider(),
            _buildDrawerItem(icon: LucideIcons.settings, title: 'Settings'),
            _buildDrawerItem(icon: LucideIcons.logOut, title: 'Logout'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Quick Stats',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.5,
                children: [
                  _buildStatCard(
                    title: 'Total Students',
                    value: '1,240',
                    icon: LucideIcons.graduationCap,
                    accentColor: Colors.blue,
                    cardColor: cardColor,
                    borderColor: borderColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _buildStatCard(
                    title: 'Teachers',
                    value: '58',
                    icon: LucideIcons.users,
                    accentColor: Colors.orange,
                    cardColor: cardColor,
                    borderColor: borderColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _buildStatCard(
                    title: 'Attendance',
                    value: '94%',
                    icon: LucideIcons.checkCircle,
                    accentColor: Colors.green,
                    cardColor: cardColor,
                    borderColor: borderColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                  _buildStatCard(
                    title: 'Messages',
                    value: '12',
                    icon: LucideIcons.messageSquare,
                    accentColor: Colors.red,
                    cardColor: cardColor,
                    borderColor: borderColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                'Recent Activity',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  border: Border.all(color: borderColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    _buildActivityTile(
                      title: 'New Student Registration',
                      subtitle: 'John Doe registered for Class 10-A',
                      time: '2 mins ago',
                      icon: LucideIcons.userPlus,
                      iconColor: Colors.blue,
                    ),
                    const Divider(height: 1),
                    _buildActivityTile(
                      title: 'Staff Meeting Scheduled',
                      subtitle: 'Weekly staff meeting at 3:00 PM',
                      time: '1 hour ago',
                      icon: LucideIcons.calendar,
                      iconColor: Colors.purple,
                    ),
                    const Divider(height: 1),
                    _buildActivityTile(
                      title: 'Attendance Report Generated',
                      subtitle: 'Monthly attendance report for September',
                      time: '3 hours ago',
                      icon: LucideIcons.fileText,
                      iconColor: Colors.green,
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

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    bool isActive = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isActive ? Colors.deepPurple : Colors.grey[700],
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.deepPurple : Colors.grey[800],
          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isActive,
      onTap: () {},
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color accentColor,
    required Color cardColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8),
        // Minimal shadow for depth without clutter
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: accentColor, size: 24),
              // Optional: Trend indicator or menu
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  color: textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTile({
    required String title,
    required String subtitle,
    required String time,
    required IconData icon,
    required Color iconColor,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: iconColor.withOpacity(0.1),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        time,
        style: TextStyle(color: Colors.grey[500], fontSize: 12),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      dense: true,
    );
  }
}
