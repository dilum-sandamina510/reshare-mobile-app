import '../models/user_model.dart';
import '../models/review_model.dart';
import '../services/mock_data_service.dart';

class UserRepository {
  UserModel _currentUser = MockDataService.currentUser;
  final List<UserModel> _topDonators = List.from(MockDataService.topDonators);
  final List<ReviewModel> _reviews = List.from(MockDataService.initialReviews);

  UserModel get currentUser => _currentUser;
  List<UserModel> get topDonators => List.unmodifiable(_topDonators);
  List<ReviewModel> get reviews => List.unmodifiable(_reviews);

  bool verifyOtp(String enteredCode) {
    if (enteredCode.length == 6) {
      _currentUser = _currentUser.copyWith(isPhoneVerified: true);
      return true;
    }
    return false;
  }

  void updateUserProfile({
    String? name,
    String? district,
    String? city,
    String? phone,
  }) {
    _currentUser = _currentUser.copyWith(
      name: name ?? _currentUser.name,
      district: district ?? _currentUser.district,
      city: city ?? _currentUser.city,
      phone: phone ?? _currentUser.phone,
    );
  }

  void incrementDonations() {
    _currentUser = _currentUser.copyWith(
      itemsDonated: _currentUser.itemsDonated + 1,
    );

    // Update currentUser position in topDonators list if present
    final index = _topDonators.indexWhere((u) => u.id == _currentUser.id);
    if (index != -1) {
      _topDonators[index] = _currentUser;
    } else {
      _topDonators.add(_currentUser);
    }

    _topDonators.sort((a, b) => b.itemsDonated.compareTo(a.itemsDonated));
  }

  void addReview(ReviewModel review) {
    _reviews.insert(0, review);
  }
}
