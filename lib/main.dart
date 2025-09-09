import 'package:flutter/material.dart';

void main() {
  runApp(KhabarApp());
}

class KhabarApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khabar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFFFF8A65),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  @override
  _AuthWrapperState createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return _isLoggedIn
        ? MainNavigationScreen()
        : LoginScreen(
            onLogin: () => setState(() => _isLoggedIn = true),
          );
  }
}

class MainNavigationScreen extends StatefulWidget {
  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    ChatListScreen(),
    CommunityScreen(),
    ZonesScreen(),
    ServicesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFFFF8A65),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on), label: 'Zones'),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Services'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

// Custom AppBar Widget
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;

  const CustomAppBar({Key? key, required this.title, this.subtitle = ''})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF8A65), Color(0xFFFFB74D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            if (subtitle.isNotEmpty)
              Text(subtitle,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

// Login Screen
class LoginScreen extends StatefulWidget {
  final VoidCallback onLogin;

  const LoginScreen({Key? key, required this.onLogin}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  bool _isLoginMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'KHABAR'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.orange.withOpacity(0.1), blurRadius: 8)
                ],
              ),
              child: Column(
                children: [
                  Text('Welcome to Khabar',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('India\'s own messaging + utility app',
                      style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 20),

                  // Tab Selector
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _isLoginMode = true),
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: _isLoginMode
                                  ? Color(0xFFFF8A65)
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('Login',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: _isLoginMode
                                        ? Colors.white
                                        : Colors.black)),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _isLoginMode = false),
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: !_isLoginMode
                                  ? Color(0xFFFF8A65)
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('Sign Up',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: !_isLoginMode
                                        ? Colors.white
                                        : Colors.black)),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  TextField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      hintText: _isLoginMode
                          ? 'Enter phone number or Khabar ID'
                          : 'Enter phone number',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),

                  if (!_isLoginMode) ...[
                    SizedBox(height: 12),
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: 'Enter your name',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],

                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleAuth,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFF8A65)),
                      child: Text(_isLoginMode ? 'Continue' : 'Sign Up'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleAuth() {
    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter phone number')),
      );
      return;
    }

    if (!_isLoginMode && _nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter your name')),
      );
      return;
    }

    // Mock success
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Welcome to Khabar!')),
    );

    widget.onLogin();
  }
}

// Chat List Screen
class ChatListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> chats = [
    {
      'name': 'Aman',
      'message': 'Hey, how are you?',
      'time': '12:30 PM',
      'unread': 2
    },
    {
      'name': 'Family',
      'message': 'See you at dinner',
      'time': '09:15 AM',
      'unread': 0
    },
    {
      'name': 'Office',
      'message': 'Meeting at 3 PM',
      'time': 'Yesterday',
      'unread': 1
    },
    {
      'name': 'College Friends',
      'message': 'Rahul: Party tonight!',
      'time': '2 hours ago',
      'unread': 3
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'KHABAR', subtitle: 'Chats'),
      body: Column(
        children: [
          // AI Assistant
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Color(0xFFFF8A65), Color(0xFFFFB74D)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(Icons.smart_toy, color: Colors.white, size: 24),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI Assistant',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      Text('Ask me anything',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
              ],
            ),
          ),

          // Chat List
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(0xFFFF8A65),
                    child: Text(chat['name'][0],
                        style: TextStyle(color: Colors.white)),
                  ),
                  title: Text(chat['name'],
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(chat['message']),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(chat['time'],
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                      if (chat['unread'] > 0)
                        Container(
                          margin: EdgeInsets.only(top: 4),
                          padding:
                              EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Color(0xFFFF8A65),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text('${chat['unread']}',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 10)),
                        ),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatScreen(chatName: chat['name']),
                        ));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Chat Screen
class ChatScreen extends StatefulWidget {
  final String chatName;

  const ChatScreen({Key? key, required this.chatName}) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  List<Map<String, dynamic>> messages = [
    {'text': 'Hi! How are you doing?', 'isMe': false, 'time': '10:30 AM'},
    {
      'text': 'I\'m good! Thanks for asking 😊',
      'isMe': true,
      'time': '10:32 AM'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.chatName),
        backgroundColor: Color(0xFFFF8A65),
        actions: [
          IconButton(icon: Icon(Icons.call), onPressed: () {}),
          IconButton(icon: Icon(Icons.videocam), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                return Align(
                  alignment: message['isMe']
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: message['isMe']
                          ? Color(0xFFFF8A65)
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      message['text'],
                      style: TextStyle(
                        color: message['isMe'] ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25)),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                FloatingActionButton.small(
                  onPressed: _sendMessage,
                  backgroundColor: Color(0xFFFF8A65),
                  child: Icon(Icons.send, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        messages.add({
          'text': _messageController.text,
          'isMe': true,
          'time': 'Now',
        });
      });
      _messageController.clear();
    }
  }
}

// Community Screen
class CommunityScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'KHABAR', subtitle: 'Community'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Regional Feed',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Powered by community + NavIC emergency hooks (mock)',
                style: TextStyle(color: Colors.grey)),
            SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                children: [
                  _buildFeedCard('Blood Donation Camp', 'Koramangala',
                      'Today 5 PM', 'Health'),
                  _buildFeedCard(
                      'Garba Night', 'Indiranagar', 'Fri 8 PM', 'Culture'),
                  _buildFeedCard('Flood Alert', 'KR Puram', 'Now', 'Emergency'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedCard(
      String title, String location, String time, String tag) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text(title,
                        style: TextStyle(fontWeight: FontWeight.bold))),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Color(0xFFFF8A65),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(tag,
                      style: TextStyle(color: Colors.white, fontSize: 10)),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text('$location • $time',
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

// Zones Screen - FIXED VERSION
class ZonesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'KHABAR', subtitle: 'Zones'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Zones',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            _buildZoneCard(context, 'Student Zone',
                'Get a unique Student ID. Keep your phone private in groups.'),
            _buildZoneCard(context, 'Business Zone',
                'Verified Business IDs build trust in chats.'),
          ],
        ),
      ),
    );
  }

  Widget _buildZoneCard(
      BuildContext context, String title, String description) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Color(0xFFFF8A65))),
            SizedBox(height: 8),
            Text(description, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                // Generate mock ID
                String id = title.contains('Student')
                    ? 'STD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}'
                    : 'BIZ-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Generated ID: $id')),
                );
              },
              style:
                  ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF8A65)),
              child: Text('Get ID'),
            ),
          ],
        ),
      ),
    );
  }
}

// Services Screen
class ServicesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'KHABAR', subtitle: 'Services'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Services Hub',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text('Transportation',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Color(0xFFFF8A65))),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                    child: _buildServiceCard(context, '🚖', 'Cab Booking',
                        'Book rides with Ola, Rapido, or Uber')),
                SizedBox(width: 8),
                Expanded(
                    child: _buildServiceCard(context, '🏍️', 'Bike Rides',
                        'Quick bike rides with Rapido, Bounce, or Yulu')),
              ],
            ),
            SizedBox(height: 16),
            Text('Food & Delivery',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Color(0xFFFF8A65))),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                    child: _buildServiceCard(context, '🍔', 'Food Delivery',
                        'Order food from Zomato, Swiggy, or Uber Eats')),
                SizedBox(width: 8),
                Expanded(
                    child: _buildServiceCard(context, '📦', 'Package Delivery',
                        'Send packages via Dunzo, Swiggy, or Blinkit')),
              ],
            ),
            SizedBox(height: 16),
            Text('Financial Services',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Color(0xFFFF8A65))),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                    child: _buildServiceCard(context, '💳', 'UPI Payment',
                        'Send money via UPI to any contact')),
                SizedBox(width: 8),
                Expanded(
                    child: _buildServiceCard(context, '🏦', 'Banking',
                        'Access banking via Paytm, PhonePe, or GPay')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(
      BuildContext context, String emoji, String title, String description) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening $title... (Demo mode)')),
        );
      },
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Text(emoji, style: TextStyle(fontSize: 24)),
              SizedBox(height: 8),
              Text(title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center),
              SizedBox(height: 4),
              Text(description,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

// Settings Screen
class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'KHABAR', subtitle: 'Settings'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Section
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFFFF8A65),
                    child: Text('U',
                        style: TextStyle(fontSize: 24, color: Colors.white)),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('User Name',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('+91 9876543210',
                            style: TextStyle(color: Colors.grey)),
                        Text('Tap to add bio',
                            style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  TextButton(onPressed: () {}, child: Text('Edit')),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Settings Options
            _buildSettingsSection('Account', [
              _buildSettingTile('🔐', 'Security & Notifications',
                  'Two-step verification, security alerts'),
              _buildSettingTile(
                  '📱', 'Change Number', 'Transfer account to new number'),
            ]),

            _buildSettingsSection('Privacy', [
              _buildSettingTile(
                  '🚫', 'Blocked Contacts', 'Manage blocked users'),
              _buildSettingTile(
                  '⏰', 'Disappearing Messages', 'Set default message timer'),
            ]),

            SizedBox(height: 20),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Logout functionality - Demo mode')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text('Logout', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> items) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF8A65))),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildSettingTile(String icon, String title, String subtitle) {
    return ListTile(
      leading: Text(icon, style: TextStyle(fontSize: 20)),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle:
          Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}
