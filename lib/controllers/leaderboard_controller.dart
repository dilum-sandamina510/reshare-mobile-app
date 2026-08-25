import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';

class LeaderboardController extends ChangeNotifier {
  final UserRepository userRepository;

  LeaderboardController({required this.userRepository});

  List<UserModel> get topDonators => userRepository.topDonators;
  UserModel get currentUser => userRepository.currentUser;

  int get currentUserRank {
    final list = topDonators;
    for (int i = 0; i < list.length; i++) {
      if (list[i].id == currentUser.id) return i + 1;
    }
    return list.length + 1;
  }
}
