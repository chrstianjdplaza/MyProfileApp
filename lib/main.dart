import 'package:flutter/material.dart';
import 'dart:convert'; // Import for JSON decoding
import 'package:http/http.dart' as http; // Import for network requests

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Inter',
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Helper function to build consistent cards
  Widget _buildSectionCard({required String title, required IconData icon, required Widget child}) {
    // Use a consistent, prominent purple color for all icons
    final Color iconColor = Colors.deepPurple.shade700; 

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: iconColor, size: 24),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            child,
          ],
        ),
      ),
    );
  }

  // Helper for Skills Section: Chips
  Widget _buildSkillChip(String label) {
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 12, color: Colors.white)),
      backgroundColor: Colors.deepPurple.shade400,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  // Helper for Projects Section: Items
  Widget _buildProjectItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 2),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
  
  // Helper for Contact Section: Rows
  Widget _buildContactRow(IconData icon, String detail) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple.shade400, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              detail,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
              overflow: TextOverflow.ellipsis, // Prevents overflow on smaller screens
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Profile Header (Simplified)
            Container(
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF60a5fa), Color(0xFF9333ea)], // blue-400 to purple-600
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 40.0),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage('assets/images/myphoto.jpg'), // Ensure this path is correct
                  ),
                ),
              ),
            ),
            
            // Profile Info
            const Padding(
              padding: EdgeInsets.only(top: 50.0, bottom: 20.0),
              child: Column(
                children: [
                  Text(
                    'Christian Jade Plaza',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'QA Tester | Technical Writer',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            
            // Main Content Area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Column(
                children: [
                  // --- Bio Section ---
                  _buildSectionCard(
                    title: 'Bio',
                    icon: Icons.check_circle,
                    child: const Text(
                      'Detail-oriented QA Tester and Technical Writer with 3 years of experience ensuring software quality and creating clear documentation. Experienced in agile environments and passionate about clear communication through comprehensive technical documentation.',
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ),

                  const SizedBox(height: 16),
                  
                  // --- Quote Widget (Now using API) ---
                  const QuoteWidget(),

                  const SizedBox(height: 16),
                  
                  // --- Skills Section ---
                  _buildSectionCard(
                    title: 'Skills',
                    icon: Icons.code,
                    child: Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: [
                        _buildSkillChip('Manual Testing'),
                        _buildSkillChip('Technical Writing'),
                        _buildSkillChip('Jira / Confluence'),
                        _buildSkillChip('Agile/Scrum'),
                        _buildSkillChip('Flutter (Basic)'),
                        _buildSkillChip('Dart (Basic)'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // --- Projects Section ---
                  _buildSectionCard(
                    title: 'Projects',
                    icon: Icons.work,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildProjectItem('Internal Bug Tracking System', 'Wrote comprehensive test plans and documentation for release.'),
                        _buildProjectItem('API Documentation Refresh', 'Led the effort to update 50+ API endpoints documentation.'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // --- Contact Information Section ---
                  _buildSectionCard(
                    title: 'Contact Information',
                    icon: Icons.contact_mail,
                    child: Column(
                      children: [
                        _buildContactRow(Icons.email, 'christian.plaza@example.com'),
                        _buildContactRow(Icons.phone, '+63 912 345 6789'),
                        _buildContactRow(Icons.link, 'linkedin.com/in/christianjadeplaza'),
                        _buildContactRow(Icons.location_on, 'Manila, Philippines'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // --- Hobbies Section ---
                  _buildSectionCard(
                    title: 'Hobbies',
                    icon: Icons.favorite,
                    child: const Text(
                      'Reading fantasy novels, playing competitive mobile games, hiking on weekends, and learning new programming languages.',
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ),
                  
                  const SizedBox(height: 40), // Extra space at the bottom
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ===============================================================
// WIDGET FOR API QUOTES
// ===============================================================

class QuoteWidget extends StatefulWidget {
  const QuoteWidget({super.key});

  @override
  State<QuoteWidget> createState() => _QuoteWidgetState();
}

class _QuoteWidgetState extends State<QuoteWidget> {
  String _quote = 'Tap for inspiration...';
  String _author = '';
  bool _isLoading = false;
  String? _errorMessage; // To hold any API/network errors

  // ZenQuotes API endpoint for a random quote
  static const String _apiUrl = 'https://zenquotes.io/api/random';

  @override
  void initState() {
    super.initState();
    _fetchQuote(); // Fetch the first quote when the widget loads
  }

  // Function to fetch a quote from the API
  Future<void> _fetchQuote() async {
    // 1. Set loading state and clear previous errors
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _quote = 'Loading quote...';
      _author = '';
    });

    try {
      // 2. Make the network request
      final response = await http.get(Uri.parse(_apiUrl));

      // 3. Check for successful response status
      if (response.statusCode == 200) {
        // Response body is a JSON array: [{"q": "...", "a": "..."}]
        final List<dynamic> jsonList = json.decode(response.body);
        
        if (jsonList.isNotEmpty) {
          final Map<String, dynamic> quoteData = jsonList[0];
          // 4. Update state with the fetched quote
          setState(() {
            _quote = quoteData['q'] ?? 'No quote found.';
            _author = quoteData['a'] ?? 'Unknown';
            _isLoading = false;
          });
        } else {
          throw Exception('Empty response from API.');
        }
      } else {
        // 5. Handle non-200 status codes
        throw Exception('Failed to load quote. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // 6. Handle network and parsing errors
      print('Error fetching quote: $e'); 
      setState(() {
        // Display a user-friendly error message
        _errorMessage = 'Failed to load quote. Tap to retry. (Network/API issue)';
        _quote = 'Quote failed to load.';
        _author = '';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: _isLoading ? null : _fetchQuote, // Disable tap while loading
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Change icon based on state
                  _isLoading 
                    ? const SizedBox(
                        height: 20, 
                        width: 20, 
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.deepPurple)
                      )
                    : Icon(
                        _errorMessage != null ? Icons.error : Icons.format_quote, 
                        color: _errorMessage != null ? Colors.red : Colors.deepPurple, 
                        size: 20
                      ),
                  const SizedBox(width: 8),
                  Text(
                    _errorMessage != null ? 'Error' : 'Daily Inspiration',
                    style: TextStyle(
                      fontSize: 16, 
                      fontWeight: FontWeight.bold, 
                      color: _errorMessage != null ? Colors.red : Colors.deepPurple.shade700
                    ),
                  ),
                ],
              ),
              const Divider(height: 20, thickness: 1),
              
              Column(
                  children: [
                    Text(
                      '"$_quote"',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: _errorMessage != null ? Colors.red.shade800 : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Only show author if a quote is successfully loaded
                    if (_author.isNotEmpty)
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '- $_author',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: 10),
              Text(
                _isLoading ? 'Fetching quote...' : 'Tap to refresh',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
              )
            ],
          ),
        ),
      ),
    );
  }
}
