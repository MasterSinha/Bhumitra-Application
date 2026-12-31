import 'package:flutter/material.dart';
import 'models/user_profile.dart';
import 'services/chat_connection_service.dart';
import 'farmer_profile_view.dart';
import 'expert_profile_view.dart';

/// A smart dynamic profile view that inspects the currently logged-in user's role
/// and renders the corresponding specialized profile screen.
class DynamicProfileView extends StatelessWidget {
  const DynamicProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final service = ChatConnectionService();

    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final role = service.currentUser.role;
        switch (role) {
          case UserRole.expert:
            return const ExpertProfileView();
          case UserRole.farmer:
          case UserRole.admin:
            return const FarmerProfileView();
        }
      },
    );
  }
}
