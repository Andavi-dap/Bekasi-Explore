import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../pages/main_page.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String name = "Loading...";
  int level = 1;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    final data = await UserService.getUser();
    final pts = data["points"] ?? 0;

    setState(() {
      name = data["name"] ?? "User";
      level = UserService.getLevel(pts);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // PREMIUM CUSTOM HEADER
          Container(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 30),
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F6E4F), Color(0xFF2EAB81)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage("https://i.pravatar.cc/150"),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "Level $level Explorer",
                          style: const TextStyle(color: Colors.white, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // MENU ITEMS
          _buildDrawerItem(Icons.home_rounded, "Home", 0),
          _buildDrawerItem(Icons.map_rounded, "Discovery Map", 1),
          _buildDrawerItem(Icons.quiz_rounded, "Bekasi Quiz", 2),
          _buildDrawerItem(Icons.person_rounded, "My Profile", 3),

          const Spacer(),
          
          // FOOTER
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const Text(
                  "Bekasi Explore",
                  style: TextStyle(color: Color(0xFF0F6E4F), fontWeight: FontWeight.bold),
                ),
                Text(
                  "v1.0.2 - Beta",
                  style: TextStyle(color: Colors.grey[400], fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, int tabIndex) {
    // Note: We don't have a reliable way to check "isActive" here without more complex state
    // but we can at least make the design better.
    
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF0F6E4F)),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 25),
      onTap: () {
        Navigator.pop(context);
        MainPageState.of(context)?.changeTab(tabIndex);
      },
    );
  }
}