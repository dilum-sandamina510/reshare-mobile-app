import 'package:flutter/material.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/item_controller.dart';
import '../../controllers/leaderboard_controller.dart';
import '../../controllers/chat_controller.dart';
import '../../controllers/donor_selection_controller.dart';
import '../../controllers/admin_controller.dart';
import '../../repositories/item_repository.dart';
import '../../repositories/user_repository.dart';
import '../../repositories/chat_repository.dart';
import 'feed_view.dart';
import '../item/give_away_create_view.dart';
import '../gamification/leaderboard_view.dart';
import '../chat/chat_view.dart';
import '../profile/profile_view.dart';

class MainNavigationView extends StatefulWidget {
  final AuthController authController;

  const MainNavigationView({super.key, required this.authController});

  @override
  State<MainNavigationView> createState() => _MainNavigationViewState();
}

class _MainNavigationViewState extends State<MainNavigationView> {
  int _currentIndex = 0;

  late final ItemRepository _itemRepository;
  late final UserRepository _userRepository;
  late final ChatRepository _chatRepository;

  late final ItemController _itemController;
  late final LeaderboardController _leaderboardController;
  late final ChatController _chatController;
  late final DonorSelectionController _donorSelectionController;
  late final AdminController _adminController;

  @override
  void initState() {
    super.initState();
    _userRepository = widget.authController.userRepository;
    _itemRepository = ItemRepository();
    _chatRepository = ChatRepository();

    _itemController = ItemController(
      itemRepository: _itemRepository,
      userRepository: _userRepository,
    );

    _leaderboardController = LeaderboardController(
      userRepository: _userRepository,
    );

    _chatController = ChatController(
      chatRepository: _chatRepository,
      userRepository: _userRepository,
    );

    _donorSelectionController = DonorSelectionController(
      itemRepository: _itemRepository,
      chatRepository: _chatRepository,
    );

    _adminController = AdminController(
      itemRepository: _itemRepository,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      FeedView(
        itemController: _itemController,
        userRepository: _userRepository,
        donorSelectionController: _donorSelectionController,
        chatController: _chatController,
      ),
      GiveAwayCreateView(
        itemController: _itemController,
        onSuccess: () {
          setState(() {
            _currentIndex = 0; // Return to feed
          });
        },
      ),
      LeaderboardView(
        leaderboardController: _leaderboardController,
      ),
      ChatConversationsListView(
        chatController: _chatController,
      ),
      ProfileView(
        userRepository: _userRepository,
        itemController: _itemController,
        adminController: _adminController,
      ),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Browse',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Give Away',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: 'Leaderboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
