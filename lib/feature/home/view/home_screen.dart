import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:SkillShare/core/color/color.dart';
import 'package:SkillShare/feature/tutor_screen/view/tutor_screen.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  final String image;

  const HomeScreen({Key? key, required this.name, required this.image})
    : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> tutorData = const [
    {
      'name': 'Aisha Rahman',
      'specialty': 'Piano Teacher',
      'actionText': '5/5',
      'isRating': true,
      'avatarUrl': 'assets/img/girl.png',
    },
    {
      'name': 'Raj Patel',
      'specialty': 'Web Development',
      'actionText': 'View Profile',
      'isRating': false,
      'avatarUrl': 'assets/img/man.png',
    },
    {
      'name': 'Emily Chen',
      'specialty': 'Graphic Design',
      'actionText': 'View Profile',
      'isRating': false,
      'avatarUrl': 'assets/img/office-worker.png',
    },
    {
      'name': 'David Lee',
      'specialty': 'Data Science',
      'actionText': 'View Profile',
      'isRating': false,
      'avatarUrl': 'assets/img/young-boy.png',
    },
  ];

  final List<Map<String, dynamic>> categoryData = const [
    {'name': 'Aisha Rahman', 'avatarUrl': 'assets/img/girl.png'},
    {'name': 'Raj Patel', 'avatarUrl': 'assets/img/man.png'},
    {'name': 'Emily Chen', 'avatarUrl': 'assets/img/office-worker.png'},
    {'name': 'David Lee', 'avatarUrl': 'assets/img/young-boy.png'},
    {'name': 'Aisha Rahman', 'avatarUrl': 'assets/img/girl.png'},
    {'name': 'Raj Patel', 'avatarUrl': 'assets/img/man.png'},
    {'name': 'Emily Chen', 'avatarUrl': 'assets/img/office-worker.png'},
    {'name': 'David Lee', 'avatarUrl': 'assets/img/young-boy.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.White,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildAppBar(),
            const SizedBox(height: 20),
            _buildCategoryStories(),
            const SizedBox(height: 24),
            _buildSectionHeader('Skill Categories'),
            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tutorData.length,
              itemBuilder: (context, index) {
                final tutor = tutorData[index];
                return _buildTutorCard(
                  name: tutor['name'],
                  specialty: tutor['specialty'],
                  actionText: tutor['actionText'],
                  isRating: tutor['isRating'],
                  avatarUrl: tutor['avatarUrl'],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(30.0)),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: AppColors.White,
            ),
          ),
        ),
        const SizedBox(width: 10),
        const CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage('assets/img/man.png'),
        ),
      ],
    );
  }

  Widget _buildCategoryStories() {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categoryData.length,
        itemBuilder: (context, index) {
          final data = categoryData[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(data['avatarUrl']),
                ),
                SizedBox(height: 6),
                Text(data["name"]),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  //
  Widget _buildTutorCard({
    required String name,
    required String specialty,
    required String actionText,
    required bool isRating,
    required String avatarUrl,
  }) {
    return Builder(
      builder: (context) {
        return Card(
          color: AppColors.White,
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 2,
          shadowColor: Colors.grey.withOpacity(0.1),
          child: ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage(avatarUrl),

              onBackgroundImageError: (exception, stackTrace) {
                // Handle error, e.g., show a placeholder icon
              },
              child: AssetImage(avatarUrl) == null ? Icon(Icons.person) : null,
            ),
            title: Text(
              name,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(specialty),
            trailing: isRating
                ? Chip(
                    label: Text(actionText),
                    backgroundColor: Colors.orange[100],
                  )
                : ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TutorProfileScreen(
                            name: name,
                            image: avatarUrl,
                            specialty: specialty,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      actionText,
                      style: TextStyle(color: AppColors.primaryColor),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal[50],
                      elevation: 0,
                    ),
                  ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TutorProfileScreen(
                    name: name,
                    image: avatarUrl,
                    specialty: specialty,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
