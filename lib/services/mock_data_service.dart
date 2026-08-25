import '../models/user_model.dart';
import '../models/item_model.dart';
import '../models/item_request_model.dart';
import '../models/review_model.dart';
import '../models/chat_model.dart';

class MockDataService {
  static final UserModel currentUser = const UserModel(
    id: 'user_001',
    name: 'Kavindu Perera',
    phone: '+94 77 123 4567',
    district: 'Colombo',
    city: 'Dehiwala',
    isPhoneVerified: true,
    itemsDonated: 12,
    itemsRequested: 3,
    rating: 4.9,
    reviewCount: 15,
  );

  static final List<String> districts = [
    'All Districts',
    'Colombo',
    'Gampaha',
    'Kalutara',
    'Kandy',
    'Matale',
    'Nuwara Eliya',
    'Galle',
    'Matara',
    'Hambantota',
    'Jaffna',
    'Kurunegala',
    'Badulla',
    'Ratnapura',
    'Anuradhapura',
  ];

  static final List<String> categories = [
    'All Categories',
    'Educational Books',
    'School Supplies',
    'Clothes',
    'Shoes',
    'Electronics',
    'Household Items',
    'Other',
  ];

  static final List<UserModel> topDonators = [
    const UserModel(
      id: 'user_top_1',
      name: 'Nimali Silva',
      phone: '+94 71 222 3344',
      district: 'Colombo',
      city: 'Nugegoda',
      isPhoneVerified: true,
      itemsDonated: 58,
      rating: 5.0,
      reviewCount: 42,
    ),
    const UserModel(
      id: 'user_top_2',
      name: 'Saman Jayasinghe',
      phone: '+94 77 444 5566',
      district: 'Kandy',
      city: 'Peradeniya',
      isPhoneVerified: true,
      itemsDonated: 34,
      rating: 4.9,
      reviewCount: 29,
    ),
    const UserModel(
      id: 'user_top_3',
      name: 'Tharindu Fernando',
      phone: '+94 76 888 9900',
      district: 'Galle',
      city: 'Hikkaduwa',
      isPhoneVerified: true,
      itemsDonated: 28,
      rating: 4.8,
      reviewCount: 22,
    ),
    currentUser,
    const UserModel(
      id: 'user_top_4',
      name: 'Fathima Rizwan',
      phone: '+94 70 111 2233',
      district: 'Gampaha',
      city: 'Negombo',
      isPhoneVerified: true,
      itemsDonated: 11,
      rating: 4.7,
      reviewCount: 9,
    ),
  ];

  static final List<ItemModel> initialItems = [
    ItemModel(
      id: 'item_101',
      title: 'Advanced Level Combined Maths Textbooks (2024)',
      description:
          'Complete set of A/L Combined Mathematics theory and past paper books. Good condition, clean notes included.',
      category: 'Educational Books',
      type: ItemType.giveAway,
      condition: ItemCondition.good,
      status: ItemStatus.available,
      ownerId: 'user_top_1',
      ownerName: 'Nimali Silva',
      ownerPhone: '+94 71 222 3344',
      ownerRating: 5.0,
      district: 'Colombo',
      city: 'Nugegoda',
      imageUrls: [
        'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=600&q=80'
      ],
      pickupMethods: [PickupMethod.directHandover, PickupMethod.courierDelivery],
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    ItemModel(
      id: 'item_102',
      title: 'Grade 10 Science & English Workbooks',
      description:
          'Grade 10 Sri Lankan syllabus textbooks and past paper collection in very good state.',
      category: 'Educational Books',
      type: ItemType.giveAway,
      condition: ItemCondition.newCondition,
      status: ItemStatus.available,
      ownerId: 'user_top_2',
      ownerName: 'Saman Jayasinghe',
      ownerPhone: '+94 77 444 5566',
      ownerRating: 4.9,
      district: 'Kandy',
      city: 'Peradeniya',
      imageUrls: [
        'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?auto=format&fit=crop&w=600&q=80'
      ],
      pickupMethods: [
        PickupMethod.directHandover,
        PickupMethod.pickMeFlash
      ],
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    ItemModel(
      id: 'item_103',
      title: 'School Backpack & Pencil Box Set',
      description:
          'Durable blue school bag suitable for primary or secondary students. Gently used.',
      category: 'School Supplies',
      type: ItemType.giveAway,
      condition: ItemCondition.good,
      status: ItemStatus.available,
      ownerId: 'user_001',
      ownerName: 'Kavindu Perera',
      ownerPhone: '+94 77 123 4567',
      ownerRating: 4.9,
      district: 'Colombo',
      city: 'Dehiwala',
      imageUrls: [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80'
      ],
      pickupMethods: [
        PickupMethod.directHandover,
        PickupMethod.pickMeFlash,
        PickupMethod.courierDelivery
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ItemModel(
      id: 'item_104',
      title: 'Used Working Scientific Calculator (fx-991ES Plus)',
      description:
          'Fully working Casio scientific calculator needed for O/L and A/L students.',
      category: 'Electronics',
      type: ItemType.giveAway,
      condition: ItemCondition.used,
      status: ItemStatus.available,
      ownerId: 'user_top_3',
      ownerName: 'Tharindu Fernando',
      ownerPhone: '+94 76 888 9900',
      ownerRating: 4.8,
      district: 'Galle',
      city: 'Hikkaduwa',
      imageUrls: [
        'https://images.unsplash.com/photo-1594980596870-8aa52a78d8cd?auto=format&fit=crop&w=600&q=80'
      ],
      pickupMethods: [PickupMethod.courierDelivery, PickupMethod.directHandover],
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    // Item Request examples
    ItemModel(
      id: 'req_201',
      title: 'URGENT: Grade 8 History & ICT Textbooks Needed',
      description:
          'Looking for Grade 8 Sinhala medium History and ICT textbooks for my younger brother.',
      category: 'Educational Books',
      type: ItemType.request,
      condition: ItemCondition.good,
      status: ItemStatus.available,
      ownerId: 'user_top_4',
      ownerName: 'Fathima Rizwan',
      ownerPhone: '+94 70 111 2233',
      ownerRating: 4.7,
      district: 'Gampaha',
      city: 'Negombo',
      imageUrls: [
        'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&w=600&q=80'
      ],
      pickupMethods: [PickupMethod.directHandover, PickupMethod.courierDelivery],
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      requestReason:
          'My brother is starting 3rd term exams and we cannot afford new textbook printings right now.',
    ),
    ItemModel(
      id: 'req_202',
      title: 'Need Men\'s Black Formal Shoes (Size 8 / 42)',
      description:
          'In need of black shoes for upcoming job interviews and university presentations.',
      category: 'Shoes',
      type: ItemType.request,
      condition: ItemCondition.good,
      status: ItemStatus.available,
      ownerId: 'user_001',
      ownerName: 'Kavindu Perera',
      ownerPhone: '+94 77 123 4567',
      ownerRating: 4.9,
      district: 'Colombo',
      city: 'Dehiwala',
      imageUrls: [
        'https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=600&q=80'
      ],
      pickupMethods: [PickupMethod.directHandover],
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      requestReason:
          'Attending graduate interviews next week and require clean formal shoes.',
    ),
  ];

  static final List<ItemRequestModel> initialRequestsForItems = [
    ItemRequestModel(
      id: 'app_301',
      itemId: 'item_101',
      itemTitle: 'Advanced Level Combined Maths Textbooks (2024)',
      requesterId: 'user_001',
      requesterName: 'Kavindu Perera',
      requesterPhone: '+94 77 123 4567',
      requesterRating: 4.9,
      reason:
          'Preparing for 2025 A/L examination self-study. Buying new books is difficult currently.',
      antiResellAgreed: true,
      status: RequestApplicationStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    ItemRequestModel(
      id: 'app_302',
      itemId: 'item_101',
      itemTitle: 'Advanced Level Combined Maths Textbooks (2024)',
      requesterId: 'user_top_4',
      requesterName: 'Fathima Rizwan',
      requesterPhone: '+94 70 111 2233',
      requesterRating: 4.7,
      reason:
          'My daughter is studying in A/L bio stream with maths elective and needs reference materials.',
      antiResellAgreed: true,
      status: RequestApplicationStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
  ];

  static final List<ChatConversationModel> initialChats = [
    ChatConversationModel(
      id: 'conv_401',
      itemId: 'item_103',
      itemTitle: 'School Backpack & Pencil Box Set',
      donorId: 'user_001',
      donorName: 'Kavindu Perera',
      requesterId: 'user_top_4',
      requesterName: 'Fathima Rizwan',
      lastMessage: 'Thank you so much! Will meet you near Dehiwala station.',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 25)),
    ),
  ];

  static final List<ChatMessageModel> initialChatMessages = [
    ChatMessageModel(
      id: 'msg_501',
      conversationId: 'conv_401',
      senderId: 'user_001',
      senderName: 'Kavindu Perera',
      content:
          'Hi Fathima! I accepted your request for the school backpack set.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 40)),
    ),
    ChatMessageModel(
      id: 'msg_502',
      conversationId: 'conv_401',
      senderId: 'user_top_4',
      senderName: 'Fathima Rizwan',
      content: 'Thank you so much! Will meet you near Dehiwala station.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
    ),
  ];

  static final List<ReviewModel> initialReviews = [
    ReviewModel(
      id: 'rev_601',
      exchangeId: 'ex_1',
      reviewerId: 'user_top_2',
      reviewerName: 'Saman Jayasinghe',
      recipientId: 'user_001',
      rating: 5.0,
      comment:
          'Very polite donor! The books were in great condition and handover was smooth.',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    ReviewModel(
      id: 'rev_602',
      exchangeId: 'ex_2',
      reviewerId: 'user_top_1',
      reviewerName: 'Nimali Silva',
      recipientId: 'user_001',
      rating: 4.8,
      comment:
          'Punctual and honest requester. Followed all community guidelines.',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];
}
