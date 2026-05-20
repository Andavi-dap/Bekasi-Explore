import 'package:flutter/material.dart';
import '../services/user_service.dart';
import 'edit_profil_page.dart';
import '../widgets/app_drawer.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = "Loading...";
  int points = 0;
  int level = 1;
  double progress = 0;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    final data = await UserService.getUser();
    int pts = data["points"] ?? 0;

    setState(() {
      name = data["name"] ?? "User";
      points = pts;
      level = UserService.getLevel(pts);
      progress = UserService.getProgress(pts);
    });
  }

  bool isUnlocked(String badge) {
    if (badge == "Doyan Makan") return points >= 1000;
    if (badge == "Pecinta Alam") return points >= 2000;
    if (badge == "Sejarawan") return points >= 3000;
    if (badge == "Profesional") return points >= 4000;
    if (badge == "Petualang") return points >= 5000;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // PREMIUM HEADER WITH STACK
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0F6E4F), Color(0xFF2EAB81)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Builder(
                            builder: (context) => IconButton(
                              icon: const Icon(Icons.menu, color: Colors.white),
                              onPressed: () => Scaffold.of(context).openDrawer(),
                            ),
                          ),
                          const Text(
                            "My Profile",
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.white),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const EditProfilePage()),
                              );
                              if (result == true) loadUser();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                // PROFILE IMAGE
                Positioned(
                  bottom: -50,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage("https://i.pravatar.cc/150"),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // NAME & LEVEL
            Text(
              name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF0F6E4F).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Level $level Explorer",
                style: const TextStyle(color: Color(0xFF0F6E4F), fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 30),

            // POINTS & PROGRESS CARD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total Poin", style: TextStyle(color: Colors.grey, fontSize: 14)),
                        Text("$points pts", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF0F6E4F))),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 10,
                        backgroundColor: Colors.grey[200],
                        color: const Color(0xFF0F6E4F),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("LVL $level", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        Text("${(progress * 100).toInt()}% to Level ${level + 1}", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        Text("LVL ${level + 1}", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // BADGES SECTION
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Badges Achievement", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            
            const SizedBox(height: 10),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: [
                _buildModernBadge("Doyan Makan", Icons.restaurant, Colors.orange),
                _buildModernBadge("Pecinta Alam", Icons.park, Colors.green),
                _buildModernBadge("Sejarawan", Icons.account_balance, Colors.blue),
                _buildModernBadge("Profesional", Icons.camera_alt, Colors.red),
                _buildModernBadge("Petualang", Icons.nightlight, Colors.purple),
                _buildModernBadge("Bekasi Pride", Icons.favorite, Colors.pink),
              ],
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildModernBadge(String title, IconData icon, Color color) {
    bool unlocked = isUnlocked(title);

    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: unlocked ? color.withOpacity(0.1) : Colors.grey[200],
            shape: BoxShape.circle,
            border: Border.all(
              color: unlocked ? color : Colors.transparent,
              width: 2,
            ),
          ),
          child: Icon(
            icon,
            color: unlocked ? color : Colors.grey[400],
            size: 30,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            color: unlocked ? Colors.black87 : Colors.grey,
            fontWeight: unlocked ? FontWeight.bold : FontWeight.normal,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}