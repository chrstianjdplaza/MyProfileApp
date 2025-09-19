import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Profile App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: 50), // To offset the profile image
            _buildProfileInfo(),
            _buildBioSection(),
            _buildSkillsSection(),
            CollapsibleSection(
              title: "Projects",
              icon: Icons.folder_open,
              iconColor: Colors.orange,
              children: [
                _buildProjectCard(
                  title: "Registrar System Documentation",
                  description: "Created user and system documentation for a university registrar system.",
                ),
                _buildProjectCard(
                  title: "ITSO System Testing – UIC",
                  description: "Performed testing, documented test cases, and identified bugs for the ITSO system.",
                ),
                _buildProjectCard(
                  title: "BrainBloom Study Tools App",
                  description: "Tested a study tools mobile app, reported defects, and suggested usability improvements.",
                ),
              ],
            ),
            CollapsibleSection(
              title: "Contact Information",
              icon: Icons.email,
              iconColor: Colors.red,
              children: [
                _buildContactItem(
                  type: 'email',
                  value: 'cplaza_200000000674@uic.edu.ph',
                  icon: Icons.email_outlined,
                ),
                _buildContactItem(
                  type: 'phone',
                  value: '+639054494087',
                  icon: Icons.phone_outlined,
                ),
                _buildContactItem(
                  type: 'location',
                  value: 'Davao City, Philippines',
                  icon: Icons.location_on_outlined,
                ),
              ],
            ),
            CollapsibleSection(
              title: "Hobbies",
              icon: Icons.star,
              iconColor: Colors.yellow,
              children: [
                _buildHobbiesSection(),
                const SizedBox(height: 16),
                _buildHobbyDescription(),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      height: 200,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF60A5FA), Color(0xFF9333EA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 0,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const CircleAvatar(
                backgroundImage: AssetImage('assets/images/myphoto.jpg'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileInfo() {
    return Container(
      padding: const EdgeInsets.only(top: 60, bottom: 20),
      alignment: Alignment.center,
      color: const Color(0xFFF9FAFB),
      child: const Column(
        children: [
          Text(
            'Christian Jade Plaza',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 4),
          Text(
            'QA Tester | Technical Writer',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBioSection() {
    return _buildCard(
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: Color(0xFF9333EA), size: 24),
              SizedBox(width: 12),
              Text(
                'Bio',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4B5563),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            'Detail-oriented QA Tester and Technical Writer with 3 years of experience ensuring software quality and creating clear documentation. Skilled in manual testing, test case design, and bug reporting with a strong focus on user experience. Experienced in agile environments and passionate about clear communication through comprehensive technical documentation. Committed to delivering high-quality software products through thorough testing and precise documentation.',
            style: TextStyle(
              color: Color(0xFF4B5563),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    final skillsData = [
      {'name': 'Manual Testing', 'percentage': 0.95},
      {'name': 'Test Case Design', 'percentage': 0.92},
      {'name': 'Bug Reporting', 'percentage': 0.90},
      {'name': 'Documentation', 'percentage': 0.88},
      {'name': 'Technical Writing', 'percentage': 0.85},
      {'name': 'Attention to Detail', 'percentage': 0.93},
    ];

    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.star, color: Color(0xFFFFCC00), size: 24),
              SizedBox(width: 12),
              Text(
                'Skills',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4B5563),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...skillsData.map((skill) {
            return _buildSkillBar(skill['name'] as String, skill['percentage'] as double);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildSkillBar(String name, double percentage) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(color: Color(0xFF374151))),
              Text('${(percentage * 100).toInt()}%', style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9333EA)),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard({required String title, required String description}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1F2937)),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem({required String type, required String value, required IconData icon}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6B7280), size: 18),
          const SizedBox(width: 12),
          Text(
            type.toUpperCase(),
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Color(0xFF1F2937)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHobbiesSection() {
    return Row(
      children: [
        _buildHobbyCard(icon: '🏀', text: 'Basketball'),
        _buildHobbyCard(icon: '🎮', text: 'Video Games'),
      ],
    );
  }

  Widget _buildHobbyCard({required String icon, required String text}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF3B82F6),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildHobbyDescription() {
    return const Text(
      'Staying active through basketball and exploring strategic thinking through gaming helps me maintain focus and problem-solving skills in my professional work.',
      style: TextStyle(
        color: Color(0xFF4B5563),
        fontSize: 12,
        height: 1.5,
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class CollapsibleSection extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final List<Widget> children;

  const CollapsibleSection({
    Key? key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.children,
  }) : super(key: key);

  @override
  _CollapsibleSectionState createState() => _CollapsibleSectionState();
}

class _CollapsibleSectionState extends State<CollapsibleSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(widget.icon, color: widget.iconColor, size: 24),
                      const SizedBox(width: 12),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4B5563),
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: const Color(0xFF6B7280),
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: widget.children,
            ),
        ],
      ),
    );
  }
}