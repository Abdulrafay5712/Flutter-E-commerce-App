import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/src/themes/light_color.dart';
import 'package:flutter_ecommerce_app/src/themes/theme.dart';
import 'package:flutter_ecommerce_app/src/widgets/title_text.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppTheme.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitleText(text: "Profile", fontSize: 27, fontWeight: FontWeight.w700),
          const SizedBox(height: 30),
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage("assets/user.png"),
                ),
                const SizedBox(height: 15),
                const TitleText(text: "John Doe", fontSize: 22, fontWeight: FontWeight.w700),
                const Text("john.doe@example.com", style: TextStyle(color: LightColor.grey)),
              ],
            ),
          ),
          const SizedBox(height: 40),
          _buildProfileItem(Icons.shopping_bag_outlined, "Order History"),
          _buildProfileItem(Icons.location_on_outlined, "Shipping Address"),
          _buildProfileItem(Icons.payment_outlined, "Payment Methods"),
          _buildProfileItem(Icons.settings_outlined, "Settings"),
          _buildProfileItem(Icons.help_outline, "Help & Support"),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(foregroundColor: LightColor.red),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout),
                SizedBox(width: 10),
                Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: AppTheme.shadow,
      ),
      child: ListTile(
        leading: Icon(icon, color: LightColor.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
