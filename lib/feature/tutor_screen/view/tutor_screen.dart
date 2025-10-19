import 'package:SkillShare/core/color/color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TutorProfileScreen extends StatefulWidget {
  final String name;
  final String image;
  final String specialty;
  const TutorProfileScreen({
    Key? key,
    required this.name,
    required this.image,
    required this.specialty,
  }) : super(key: key);

  @override
  State<TutorProfileScreen> createState() => _TutorProfileScreenState();
}

class _TutorProfileScreenState extends State<TutorProfileScreen> {
  final List<Map<String, dynamic>> tutorData = const [
    {
      'name': 'Aisha',
      'specialty': 'Piano Teacher',
      'actionText': 'React',
      'isRating': true,
      'avatarUrl': 'assets/img/boy.png',
    },
    {
      'name': 'Raj Patel',
      'specialty': 'Web Development',
      'actionText': 'React',
      'isRating': false,
      'avatarUrl': 'assets/img/business-man.png',
    },
    {
      'name': 'Emily Chen',
      'specialty': 'Graphic Design',
      'actionText': 'Decline',
      'isRating': false,
      'avatarUrl': 'assets/img/office-worker.png',
    },
    {
      'name': 'David',
      'specialty': 'Data Science',
      'actionText': 'React',
      'isRating': false,
      'avatarUrl': 'assets/img/young-boy.png',
    },
    {
      'name': 'David Lee',
      'specialty': 'Data Science',
      'actionText': 'decline',
      'isRating': false,
      'avatarUrl': 'assets/img/young-boy.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(radius: 60, backgroundImage: AssetImage(widget.image)),
            const SizedBox(height: 16),
            Text(
              widget.name,
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.specialty,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star_half, color: Colors.orange, size: 20),
                SizedBox(width: 8),
                Text('4.5 (173 Reviews)'),
              ],
            ),
            const SizedBox(height: 24),

            // message and schedule buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text(
                      'Message',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: const Color(0xFF00796B),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text(
                      'Schedule',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.orange,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              'About Me',
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit Lorem ipsum dolor sit amet, consectetur adipiscing elit',
            ),
            const SizedBox(height: 24),
            _buildSkillsSection(),
            const SizedBox(height: 20),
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

  // section widget
  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: TextStyle(color: Colors.grey[700], height: 1.5, fontSize: 17),
        ),
      ],
    );
  }

  // skills section
  Widget _buildSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills Offered',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 2.0,
          // runSpacing: 8.0,
          children: [
            'HTML',
            'CSS',
            'JavaScript',
            'React',
            'Node.js',
          ].map((skill) => Chip(label: Text(skill))).toList(),
        ),
      ],
    );
  }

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

            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star, color: Colors.orange, size: 20),
                Icon(Icons.star_half, color: Colors.orange, size: 20),
              ],
            ),
            trailing: isRating
                ? Chip(
                    label: Text(actionText),
                    backgroundColor: Colors.orange[100],
                  )
                : ElevatedButton(
                    onPressed: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => TutorProfileScreen(
                      //         name:name,
                      //         image:avatarUrl
                      //     ),
                      //   ),
                      // );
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
            onTap: () {},
          ),
        );
      },
    );
  }
}
