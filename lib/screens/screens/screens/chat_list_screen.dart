import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/ai_assistant_widget.dart';
import '../services/chat_service.dart';
import '../models/chat_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';
import 'chat_screen.dart';

class ChatListScreen extends StatefulWidget {
  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final ChatService _chatService = ChatService();
  List<ChatModel> _allChats = [];
  List<ChatModel> _filteredChats = [];
  String _selectedSection = 'All';

  @override
  void initState() {
    super.initState();
    _loadChats();
  }

  void _loadChats() {
    _allChats = _chatService.getDemoChats();
    _filterChats();
  }

  void _filterChats() {
    setState(() {
      if (_selectedSection == 'All') {
        _filteredChats = _allChats;
      } else {
        _filteredChats = _allChats
            .where((chat) => chat.section == _selectedSection)
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'KHABAR',
        subtitle: 'Chats',
        showBackButton: false,
      ),
      body: Column(
        children: [
          AIAssistantWidget(
            onTap: _openAIAssistant,
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              margin: EdgeInsets.symmetric(horizontal: 16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.08),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildSectionTabs(),
                SizedBox(height: 16),
                _buildChatList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: AppConstants.chatSections.map((section) {
          final isSelected = section == _selectedSection;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedSection = section);
              _filterChats();
            },
            child: Container(
              margin: EdgeInsets.only(right: 8),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.peachLight,
                ),
              ),
              child: Text(
                section,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildChatList() {
    if (_filteredChats.isEmpty) {
      return Container(
        height: 200,
        child: Center(
          child: Text(
            'No chats in this section',
            style: TextStyle(color: AppColors.subtext),
          ),
        ),
      );
    }

    return Container(
      height: 400,
      child: ListView.builder(
        itemCount: _filteredChats.length,
        itemBuilder: (context, index) {
          final chat = _filteredChats[index];
          return _buildChatItem(chat);
        },
      ),
    );
  }

  Widget _buildChatItem(ChatModel chat) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.peachLight),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(12),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.primary,
              child: Text(
                chat.isGroup ? '👥' : chat.name[0],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: chat.isGroup ? 20 : 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (chat.isGroup)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      '${chat.members}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              )
            else if (chat.online)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              chat.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              chat.time,
              style: TextStyle(
                color: AppColors.subtext,
                fontSize: 12,
              ),
            ),
          ],
        ),
        subtitle: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                chat.lastMessage,
                style: TextStyle(color: AppColors.subtext),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (chat.unread > 0)
              Container(
                margin: EdgeInsets.only(left: 8),
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${chat.unread}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
        onTap: () => _openChat(chat),
      ),
    );
  }

  void _openChat(ChatModel chat) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(chatData: chat),
      ),
    );
  }

  void _openAIAssistant() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('AI Assistant'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Ask me anything...',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(
                        'AI Assistant: I\'m here to help! This is a demo response.')),
              );
            },
            child: Text('Ask'),
          ),
        ],
      ),
    );
  }
}
