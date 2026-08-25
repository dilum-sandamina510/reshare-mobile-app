import 'package:flutter/material.dart';

enum AppLanguage {
  english('en', 'English', '🇬🇧'),
  sinhala('si', 'සිංහල', '🇱🇰'),
  tamil('ta', 'தமிழ்', '🇱🇰');

  final String code;
  final String displayName;
  final String flag;

  const AppLanguage(this.code, this.displayName, this.flag);
}

class LocalizationService extends ChangeNotifier {
  static final LocalizationService instance = LocalizationService._internal();

  LocalizationService._internal();

  AppLanguage _currentLanguage = AppLanguage.english;

  AppLanguage get currentLanguage => _currentLanguage;

  void setLanguage(AppLanguage language) {
    if (_currentLanguage != language) {
      _currentLanguage = language;
      notifyListeners();
    }
  }

  static const Map<String, Map<String, String>> _localizedStrings = {
    'appTitle': {
      'en': 'ReShare',
      'si': 'රීෂෙයාර් (ReShare)',
      'ta': 'ரீஷேர் (ReShare)',
    },
    'tagline': {
      'en': 'Give What You Don\'t Need. Get What You Do.',
      'si': 'ඔබට අනවශ්‍ය දේ පරිත්‍යාග කරන්න. අවශ්‍ය දේ ලබාගන්න.',
      'ta': 'உங்களுக்குத் தேவையில்லாததைக் கொடுங்கள். தேவையானதைப் பெறுங்கள்.',
    },
    'phoneVerification': {
      'en': 'OTP Phone Verification',
      'si': 'දුරකථන අංකය තහවුරු කිරීම (OTP)',
      'ta': 'தொலைபேசி சரிபார்ப்பு (OTP)',
    },
    'enterPhonePrompt': {
      'en': 'Enter your mobile phone number to receive a verification code',
      'si': 'තහවුරු කිරීමේ කේතය ලබා ගැනීමට ඔබගේ ජංගම දුරකථන අංකය ඇතුළත් කරන්න',
      'ta': 'சரிபார்ப்புக் குறியீட்டைப் பெற உங்கள் மொபைல் எண்ணை உள்ளிடவும்',
    },
    'sendOtp': {
      'en': 'Send Verification Code',
      'si': 'තහවුරු කිරීමේ කේතය යවන්න',
      'ta': 'சரிபார்ப்புக் குறியீட்டை அனுப்பு',
    },
    'enterOtpPrompt': {
      'en': 'Enter the 6-digit OTP code sent to your mobile',
      'si': 'ඔබගේ දුරකථනයට එවූ ඉලක්කම් 6ක OTP කේතය ඇතුළත් කරන්න',
      'ta': 'உங்கள் மொபைலுக்கு அனுப்பப்பட்ட 6 இலக்க OTP குறியீட்டை உள்ளிடவும்',
    },
    'verifyAndContinue': {
      'en': 'Verify & Continue',
      'si': 'තහවුරු කර ඉදිරියට යන්න',
      'ta': 'சரிபார்த்து தொடரவும்',
    },
    'giveAway': {
      'en': 'Give Away',
      'si': 'පරිත්‍යාග කරන්න',
      'ta': 'தானம் செய்',
    },
    'itemRequests': {
      'en': 'Item Requests',
      'si': 'ඉල්ලීම්',
      'ta': 'தேவைகள்',
    },
    'searchPlaceholder': {
      'en': 'Search items, books, clothes...',
      'si': 'භාණ්ඩ, පොත්, ඇඳුම් සොයන්න...',
      'ta': 'பொருட்கள், புத்தகங்கள், ஆடைகளைத் தேடுங்கள்...',
    },
    'allCategories': {
      'en': 'All Categories',
      'si': 'සියලු කාණ්ඩ',
      'ta': 'அனைத்து பிரிவுகளும்',
    },
    'educationalBooks': {
      'en': 'Educational Books',
      'si': 'අධ්‍යාපනික පොත්',
      'ta': 'கல்விப் புத்தகங்கள்',
    },
    'schoolSupplies': {
      'en': 'School Supplies',
      'si': 'පාසල් උපකරණ',
      'ta': 'பள்ளிப் பொருட்கள்',
    },
    'clothes': {
      'en': 'Clothes',
      'si': 'ඇඳුම් පැළඳුම්',
      'ta': 'ஆடைகள்',
    },
    'shoes': {
      'en': 'Shoes',
      'si': 'සපත්තු',
      'ta': 'காலணிகள்',
    },
    'electronics': {
      'en': 'Electronics',
      'si': 'විද්‍යුත් උපකරණ',
      'ta': 'மின்னணு பொருட்கள்',
    },
    'householdItems': {
      'en': 'Household Items',
      'si': 'ගෘහස්ත භාණ්ඩ',
      'ta': 'வீட்டு உபயோகப் பொருட்கள்',
    },
    'other': {
      'en': 'Other',
      'si': 'වෙනත්',
      'ta': 'மற்றவை',
    },
    'antiResellDeclarationTitle': {
      'en': 'Anti-Resell Declaration',
      'si': 'නැවත විකිණීම වැළැක්වීමේ ප්‍රකාශය',
      'ta': 'மறுவிற்பனை எதிர்ப்பு பிரகடனம்',
    },
    'antiResellDeclarationText': {
      'en': 'I confirm that I will not resell this donated item.',
      'si': 'මෙම පරිත්‍යාග ලත් භාණ්ඩය මම කිසිදු මුදලකට නැවත නොවිණන බවට තහවුරු කරමි.',
      'ta': 'இந்த நன்கொடை பொருளை நான் லாபத்திற்காக மறுவிற்பனை செய்ய மாட்டேன் என்று உறுதிப்படுத்துகிறேன்.',
    },
    'topDonatorsLeaderboard': {
      'en': 'Top Donators Leaderboard',
      'si': 'ඉහළම පරිත්‍යාගශීලීන්ගේ නාමාවලිය',
      'ta': 'சிறந்த நன்கொடையாளர்கள் பட்டியல்',
    },
    'myProfile': {
      'en': 'My Profile',
      'si': 'මගේ ගිණුම',
      'ta': 'எனது சுயவிவரம்',
    },
    'inAppChat': {
      'en': 'In-App Chat',
      'si': 'පණිවුඩ',
      'ta': 'செய்திகள்',
    },
    'adminDashboard': {
      'en': 'Admin Dashboard',
      'si': 'පරිපාලන පුවරුව',
      'ta': 'நிர்வாகப் பலகை',
    },
    'condition': {
      'en': 'Condition',
      'si': 'තත්ත්වය',
      'ta': 'நிலைமை',
    },
    'location': {
      'en': 'Location',
      'si': 'ස්ථානය',
      'ta': 'இருப்பிடம்',
    },
    'requestItem': {
      'en': 'Request Item',
      'si': 'භාණ්ඩය ඉල්ලන්න',
      'ta': 'பொருளைக் கோருங்கள்',
    },
    'createPost': {
      'en': 'Create Post',
      'si': 'නව ලිපියක් එක් කරන්න',
      'ta': 'புதிய பதிவு உருவாக்கு',
    },
  };

  String getText(String key) {
    final map = _localizedStrings[key];
    if (map == null) return key;
    return map[_currentLanguage.code] ?? map['en'] ?? key;
  }
}
