import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.settings, color: AppColors.cyan), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Header
            const CircleAvatar(
              radius: 60,
              backgroundColor: AppColors.cyan,
              child: CircleAvatar(
                radius: 56,
                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?q=80&w=1000&auto=format&fit=crop'),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'John Doe',
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'john.doe@example.com',
              style: TextStyle(color: AppColors.textGrey, fontSize: 16),
            ),
            const SizedBox(height: 32),
            
            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem('12', 'Rides'),
                _buildStatItem('4.8', 'Rating'),
                _buildStatItem('₹4500', 'Spent'),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Menu Items
            _buildMenuItem(Icons.notifications, 'Notifications', 'Check your alerts', context),
            _buildMenuItem(Icons.history, 'Booking History', 'Your past rides', context),
            _buildMenuItem(Icons.favorite, 'Favorites', 'Bikes you liked', context),
            _buildMenuItem(Icons.payment, 'Payment Methods', 'Manage cards', context),
            _buildMenuItem(Icons.help, 'Support', 'Get help', context),
            
            const SizedBox(height: 32),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                  child: const Text('Logout', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(color: AppColors.cyan, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.textGrey, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle, BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.darkBlueSecondary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.cyan),
      ),
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
      trailing: const Icon(Icons.arrow_forward_ios, color: AppColors.textGrey, size: 14),
      onTap: () {},
    );
  }
}
