import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bhumitra/models/user_profile.dart';
import 'package:bhumitra/services/chat_connection_service.dart';
import 'package:bhumitra/farmer_profile_view.dart';
import 'package:bhumitra/expert_profile_view.dart';
import 'package:bhumitra/dynamic_profile_view.dart';

void main() {
  group('Dynamic Role-Based Profile Tests', () {
    late ChatConnectionService service;

    setUp(() {
      service = ChatConnectionService();
    });

    test('Farmer profile contains farmer-specific properties', () {
      service.loginAsRole(UserRole.farmer);
      expect(service.currentUser.isFarmer, isTrue);
      expect(service.currentUser.name, 'Ramesh Jensen');
      expect(service.currentUser.farmSize, '18.5 Acres');
      expect(service.currentUser.titleOrCrop, contains('Wheat'));
    });

    test('Expert profile contains expert-specific properties', () {
      service.loginAsRole(UserRole.expert);
      expect(service.currentUser.isExpert, isTrue);
      expect(service.currentUser.name, 'Dr. Amit Verma');
      expect(service.currentUser.connectionCode, 'BHUMI-AMIT-9921');
      expect(service.currentUser.titleOrCrop, contains('Agronomist'));
      expect(service.currentUser.rating, 4.9);
    });

    test('updateCurrentUser modifies the active profile and notifies listeners', () {
      service.loginAsRole(UserRole.farmer);
      final original = service.currentUser;
      final updated = original.copyWith(
        name: 'Ramesh Jensen (Updated)',
        farmSize: '25.0 Acres',
      );

      service.updateCurrentUser(updated);
      expect(service.currentUser.name, 'Ramesh Jensen (Updated)');
      expect(service.currentUser.farmSize, '25.0 Acres');
    });

    testWidgets('DynamicProfileView renders FarmerProfileView when logged in as Farmer', (tester) async {
      service.loginAsRole(UserRole.farmer);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DynamicProfileView(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(FarmerProfileView), findsOneWidget);
      expect(find.textContaining('Farmer:'), findsOneWidget);
      expect(find.textContaining('FARM HOLDING & FIELD DATA'), findsOneWidget);
    });

    testWidgets('DynamicProfileView renders ExpertProfileView when logged in as Expert', (tester) async {
      service.loginAsRole(UserRole.expert);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DynamicProfileView(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ExpertProfileView), findsOneWidget);
      expect(find.text('Agronomist Profile'), findsOneWidget);
      expect(find.text('YOUR CONNECTION CODE'), findsOneWidget);
      expect(find.text('BHUMI-AMIT-9921'), findsOneWidget);
    });
  });
}
