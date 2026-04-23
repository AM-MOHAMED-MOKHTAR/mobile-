import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  ✅ Colors (Fixed - no errors)
  static const Color primaryGreen = Color(0xFF2DB042);
  static const Color backgroundGreen = Color(0xFFE8F5E9);
  static const Color softGrey = Color(0xFFF5F5F5);

  Dummy Data
  final String userName = "Amany";
  final String email = "amany@university.edu";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      AppBar
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {
              debugPrint("Settings clicked");
            },
          ),
        ],
      ),

      // Body
      body: SingleChildScrollView(
        child: Column(
          children: [
           Header
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: backgroundGreen,
                    child: const Icon(Icons.person,
                        size: 50, color: primaryGreen),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello, $userName",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        email,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            🟢 Quick Buttons (UPDATED)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildHeaderButton("Home"),
                      const SizedBox(width: 10),
                      _buildHeaderButton("Categories"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildHeaderButton("My Cart"),
                      const SizedBox(width: 10),
                      _buildHeaderButton("Favorite"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Divider(height: 1, thickness: 10, color: softGrey),

            List Items
            _buildListTile(Icons.shopping_bag_outlined, "Orders history"),
            _buildListTile(Icons.favorite_border, "Your Wishlist"),
            _buildListTile(Icons.location_on_outlined, "Shipping Addresses"),
            _buildListTile(Icons.payment_outlined, "Payment Methods"),
            _buildListTile(Icons.help_outline, "Customer Service"),

            Sign Out
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  side: const BorderSide(color: primaryGreen),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  debugPrint("Signed out");
                },
                child: const Text(
                  "Sign Out",
                  style: TextStyle(
                    color: primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Header Button
  static Widget _buildHeaderButton(String title) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          debugPrint("$title clicked");
        },
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            color: softGrey,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Center(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }

   List Tile
  static Widget _buildListTile(IconData icon, String title) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: backgroundGreen,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: primaryGreen),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.arrow_forward_ios,
          size: 16, color: Colors.grey),
      onTap: () {
        debugPrint("$title tapped");
      },
    );
  }
}