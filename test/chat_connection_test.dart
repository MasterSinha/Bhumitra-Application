import 'package:flutter_test/flutter_test.dart';
import 'package:bhumitra/models/user_profile.dart';
import 'package:bhumitra/services/chat_connection_service.dart';

void main() {
  group('ChatConnectionService Tests', () {
    late ChatConnectionService service;

    setUp(() {
      service = ChatConnectionService();
      service.resetForTesting();
    });

    test('Initial Farmer state has conversations and correct role', () {
      service.loginAsRole(UserRole.farmer);
      expect(service.currentUser.isFarmer, isTrue);

      final convs = service.getConversationsForCurrentUser();
      expect(convs.isNotEmpty, isTrue);
      expect(convs.first.expertName, 'Dr. Amit Verma');
    });

    test('Initial Expert state has unique connection code and connected count', () {
      service.loginAsRole(UserRole.expert);
      expect(service.currentUser.isExpert, isTrue);
      expect(service.getExpertConnectionCode(), 'BHUMI-AMIT-9921');
      expect(service.getConnectedFarmersCount(), greaterThanOrEqualTo(1));
    });

    test('Connecting with invalid code fails gracefully with descriptive error', () async {
      service.loginAsRole(UserRole.farmer);
      final result = await service.validateAndConnectWithCode('INVALID-999');

      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, contains('Invalid connection code'));
    });

    test('Connecting with already connected expert prevents duplicate connection', () async {
      service.loginAsRole(UserRole.farmer);
      // Dr. Amit Verma is already connected to Farmer Ramesh in mock data
      final result = await service.validateAndConnectWithCode('BHUMI-AMIT-9921');

      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, contains('already connected'));
    });

    test('Connecting with a new valid expert code succeeds and creates conversation', () async {
      service.loginAsRole(UserRole.farmer);
      // Connect with Dr. Priya Sharma
      final result = await service.validateAndConnectWithCode('BHUMI-PRIYA-4012');

      expect(result.isSuccess, isTrue);
      expect(result.expert?.name, 'Dr. Priya Sharma');
      expect(result.conversation, isNotNull);

      final updatedConvs = service.getConversationsForCurrentUser();
      final hasPriya = updatedConvs.any((c) => c.expertName == 'Dr. Priya Sharma');
      expect(hasPriya, isTrue);
    });

    test('Sending message updates conversation last message', () async {
      service.loginAsRole(UserRole.farmer);
      final convs = service.getConversationsForCurrentUser();
      final convId = convs.first.id;

      const messageText = 'Unit test message for crop advisory';
      await service.sendMessage(convId, messageText);

      final msgs = service.getMessages(convId);
      expect(msgs.any((m) => m.text == messageText), isTrue);

      final updatedConv = service.getConversationById(convId);
      expect(updatedConv?.lastMessage, messageText);
    });
  });
}
