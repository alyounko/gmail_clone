import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../models/email_model.dart';
import '../widgets/email_list_item.dart';
import '../widgets/search_bar.dart';
import '../screens/email_detail_screen.dart';

class GmailInboxScreen extends StatefulWidget {
  const GmailInboxScreen({super.key});

  @override
  State<GmailInboxScreen> createState() => _GmailInboxScreenState();
}

class _GmailInboxScreenState extends State<GmailInboxScreen> {
  late ScrollController _scrollController;
  bool _isFabExtended = true;

  final List<Email> emails = [
    Email(
      sender: 'Promotions',
      subject: 'Reddit — "100 megapixel img m..."',
      body: 'Check out the latest deals!',
      fullBody:
          'This is the full content for the Promotions email. It can be a much longer text to simulate a real email body.',
      time: '11:30 AM',
      isUnread: true,
      avatar: const Icon(Icons.local_offer, color: Colors.white),
      avatarColor: Colors.green,
      hasNewTag: true,
    ),
    Email(
      sender: 'Reddit',
      subject: '"Ok?"',
      body: 'r/ChatGPT: Ok?',
      fullBody:
          'From r/ChatGPT:\n\nUser1: Ok?\nUser2: Ok.\n\nThis is a static representation of the email content that opens when you tap on the list item.',
      time: '10:06 AM',
      isUnread: true,
      avatar: Image.network(
        'https://images.icon-icons.com/1195/PNG/512/1490889653-reddit_82537.png',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.circle, color: Colors.white),
      ),
      avatarColor: Colors.orange,
      hasNewTag: false,
    ),
    Email(
      sender: 'Pintrest',
      subject: 'Win the New Era of AI Genraed images',
      body: 'Did you get your 5 free months yet?',
      fullBody:
          'Hello,\n\nAre you ready to dominate the new era of AI-powered Images? We are offering an exclusive deal for 5 free months of our premium service.\n\nClick here to learn more.\n\nBest,\nNeil Patel',
      time: 'Aug 15',
      isUnread: false,
      avatar: Image.network(
        'https://images.icon-icons.com/1195/PNG/512/1490889708-pinterest_82532.png',
        fit: BoxFit.cover,
      ),
      avatarColor: Colors.transparent,
      hasNewTag: false,
    ),
    Email(
      sender: 'Social',
      subject: 'LinkedIn — Mohamed, follow W...',
      body: 'You have new notifications',
      fullBody:
          'This is the full content for the Social email. You have new connection requests and notifications from your network.',
      time: 'Aug 15',
      isUnread: true,
      avatar: const Icon(Icons.people, color: Colors.white),
      avatarColor: Colors.blue,
      hasNewTag: true,
    ),
    Email(
      sender: 'Google Gemini',
      subject: 'تحديثات مهمة في "تطبيقات Gemini"',
      body: 'بياناتك تحت سيطرتك مع ميزاتنا وإعداداتنا الجديدة...',
      fullBody:
          'مرحباً،\n\nلقد قمنا بتحديث تطبيقات Gemini بميزات جديدة تمنحك تحكمًا أكبر في بياناتك. يمكنك الآن مراجعة إعدادات الخصوصية الجديدة وتخصيص تجربتك.\n\nشكرًا لك،\nفريق Google Gemini',
      time: 'Aug 15',
      isUnread: false,
      avatar: const Icon(Icons.auto_awesome, color: Colors.white),
      avatarColor: Colors.purpleAccent,
      hasNewTag: false,
    ),
    Email(
      sender: 'GitHub',
      subject: 'Your weekly digest',
      body: 'See what’s new in your network.',
      fullBody:
          'Here is your weekly digest from GitHub. Check out repositories from people you follow and see what they have been working on.',
      time: 'Aug 14',
      isUnread: false,
      avatar: Image.network(
        'https://images.icon-icons.com/936/PNG/512/github-logo_icon-icons.com_73546.png',
        fit: BoxFit.cover,
      ),
      avatarColor: Colors.transparent,
      hasNewTag: false,
    ),
    Email(
      sender: 'Figma',
      subject: 'New comments on "App Design System"',
      body: 'Jane Doe mentioned you in a comment.',
      fullBody:
          'Jane Doe mentioned you in the file "App Design System".\n\n"Hey, can you take a look at the new button styles I added?"',
      time: 'Aug 14',
      isUnread: true,
      avatar: Image.network(
        'https://images.icon-icons.com/2429/PNG/512/figma_logo_icon_147289.png',
        fit: BoxFit.cover,
      ),
      avatarColor: Colors.transparent,
      hasNewTag: false,
    ),
    Email(
      sender: 'Amazon',
      subject: 'Your order of "Flutter for Beginners" has shipped!',
      body: 'Arriving tomorrow, August 17.',
      fullBody:
          'Great news! Your order has been shipped and is scheduled to arrive tomorrow. You can track your package using the link below.',
      time: 'Aug 13',
      isUnread: false,
      avatar: Image.network(
        'https://images.icon-icons.com/836/PNG/512/Amazon_icon-icons.com_66787.png',
        fit: BoxFit.cover,
      ),
      avatarColor: Colors.transparent,
      hasNewTag: false,
    ),
    Email(
      sender: 'Trello',
      subject: 'Card "Deploy to production" is due today',
      body: 'This card is on your "To Do" list.',
      fullBody:
          'Just a friendly reminder that the Trello card "Deploy to production" on your "Project Phoenix" board is due today.',
      time: 'Aug 12',
      isUnread: false,
      avatar: const Icon(Icons.checklist, color: Colors.white),
      avatarColor: Colors.lightBlue,
      hasNewTag: false,
    ),
    Email(
      sender: 'Dropbox',
      subject: 'Your storage is almost full',
      body: 'You have used 95% of your 2 GB of space.',
      fullBody:
          'Your Dropbox is almost out of space. Upgrade now to get more storage and keep your files safe.',
      time: 'Aug 11',
      isUnread: false,
      avatar: Image.network(
        'https://images.icon-icons.com/836/PNG/512/Dropbox_icon-icons.com_66767.png',
        fit: BoxFit.cover,
      ),
      avatarColor: Colors.transparent,
      hasNewTag: false,
    ),
    Email(
      sender: 'Slack',
      subject: 'You have 3 new messages',
      body: 'From the #general channel.',
      fullBody:
          'You have new messages in the #general channel in your workspace. Catch up on the conversation now.',
      time: 'Aug 10',
      isUnread: true,
      avatar: Image.network(
        'https://images.icon-icons.com/2699/PNG/512/slack_logo_icon_170727.png',
        fit: BoxFit.cover,
      ),
      avatarColor: Colors.transparent,
      hasNewTag: false,
    ),
    Email(
      sender: 'Coursera',
      subject: 'New course recommendation for you',
      body: 'Advanced Dart and Flutter',
      fullBody:
          'Based on your recent activity, we think you would be interested in our new course: "Advanced Dart and Flutter". Enroll today!',
      time: 'Aug 9',
      isUnread: false,
      avatar: Image.network(
        'https://images.icon-icons.com/2699/PNG/512/coursera_logo_icon_169326.png',
        fit: BoxFit.cover,
      ),
      avatarColor: Colors.transparent,
      hasNewTag: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      final direction = _scrollController.position.userScrollDirection;
      if (direction == ScrollDirection.reverse && _isFabExtended) {
        setState(() => _isFabExtended = false);
      } else if (direction == ScrollDirection.forward && !_isFabExtended) {
        setState(() => _isFabExtended = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onEmailTapped(Email email) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmailDetailScreen(
          email: email,
          onStatusChanged: () {
            setState(() => email.isUnread = !email.isUnread);
          },
        ),
      ),
    );
    if (email.isUnread) {
      setState(() => email.isUnread = false);
    }
  }

  void _showMarkAsReadDialog(Email email) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          backgroundColor: const Color(0xFF2E2E2E),
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () {
                setState(() {
                  email.isUnread = !email.isUnread;
                });
                Navigator.pop(context);
              },
              child: Text(
                email.isUnread ? 'Mark as read' : 'Mark as unread',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: SizeTransition(
                sizeFactor: animation,
                axis: Axis.horizontal,
                child: child,
              ),
            );
          },
          child: _isFabExtended
              ? const Text('Compose', style: TextStyle(color: Colors.white))
              : null,
        ),
        icon: const Icon(Icons.edit_outlined, color: Colors.white),
        backgroundColor: const Color(0xFF3F82FD),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      bottomNavigationBar: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
       
        height: _isFabExtended ? kBottomNavigationBarHeight : 0,

        // Wrap prevents layout errors when the container's height is 0

        child: Wrap(
          children: [
            BottomNavigationBar(
              backgroundColor: const Color(0xFF1F1F1F),
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey,
              currentIndex: 0,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.mail),
                  label: 'Mail',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.video_camera_front_outlined),
                  label: 'Meet',
                ),
              ],
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const MySearchBar(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Text(
                'Primary',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                itemCount: emails.length,
                itemBuilder: (context, index) {
                  final email = emails[index];
                  return EmailListItem(
                    email: email,
                    onTap: () => _onEmailTapped(email),
                    onLongPress: () => _showMarkAsReadDialog(email),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
