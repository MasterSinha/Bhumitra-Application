import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'farmer_home_screen.dart';
import 'expert_home_screen.dart';
import 'admin_home_screen.dart';
import 'models/user_profile.dart';
import 'services/chat_connection_service.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  String selectedRole = 'Farmer';
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: _SignInAppBar(),
      ),
      body: GestureDetector(
        // Dismiss keyboard when tapping outside input fields
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Sign In',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF001F3F),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter your credentials to access the platform.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF757575),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Phone Number',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF001F3F),
                ),
              ),
              const SizedBox(height: 8),
              _PhoneField(controller: _phoneController),
              const SizedBox(height: 16),
              const _VerifyOTPButton(),
              const SizedBox(height: 32),
              const Text(
                'Select Role',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF001F3F),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _RoleCard(role: 'Farmer', selectedRole: selectedRole, onSelected: (r) => setState(() => selectedRole = r))),
                  const SizedBox(width: 8),
                  Expanded(child: _RoleCard(role: 'Expert', selectedRole: selectedRole, onSelected: (r) => setState(() => selectedRole = r))),
                  const SizedBox(width: 8),
                  Expanded(child: _RoleCard(role: 'Admin', selectedRole: selectedRole, onSelected: (r) => setState(() => selectedRole = r))),
                ],
              ),
              const SizedBox(height: 40),
              _SignInActionButton(selectedRole: selectedRole),
              const SizedBox(height: 24),
              const _FooterLinks(),
              const SizedBox(height: 40),
              const _BrandingFooterCard(),
              const SizedBox(height: 20),
              const _VersionFooter(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignInAppBar extends StatelessWidget {
  const _SignInAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LogoIcon(),
          SizedBox(width: 8),
          Text(
            'BHUMITRA',
            style: TextStyle(
              color: Color(0xFF001F3F),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoIcon extends StatelessWidget {
  const _LogoIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(
        color: Color(0xFFF5F5F5),
        shape: BoxShape.circle,
      ),
      child: const Icon(LucideIcons.sprout, color: Colors.green, size: 20),
    );
  }
}

class _PhoneField extends StatelessWidget {
  final TextEditingController controller;
  const _PhoneField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        hintText: '+91 00000 00000',
        prefixIcon: const Icon(LucideIcons.phone),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFEEEEEE)),
        ),
      ),
    );
  }
}

class _VerifyOTPButton extends StatelessWidget {
  const _VerifyOTPButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFEEEEEE)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: const Text(
          'Verify OTP',
          style: TextStyle(color: Color(0xFF001F3F)),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String role;
  final String selectedRole;
  final ValueChanged<String> onSelected;

  const _RoleCard({
    required this.role,
    required this.selectedRole,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedRole == role;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          debugPrint('Role tapped: $role');
          onSelected(role);
        },
        borderRadius: BorderRadius.circular(4),
        splashColor: const Color(0xFF001F3F).withAlpha(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFF0F4F8) : Colors.white,
            border: Border.all(
              color: isSelected ? const Color(0xFF001F3F) : const Color(0xFFEEEEEE),
              width: isSelected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            children: [
              _RoleCircleIndicator(isSelected: isSelected),
              const SizedBox(height: 8),
              Text(
                role,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: const Color(0xFF001F3F),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCircleIndicator extends StatelessWidget {
  final bool isSelected;
  const _RoleCircleIndicator({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? const Color(0xFF001F3F) : const Color(0xFFBDBDBD),
          width: 2,
        ),
      ),
      child: isSelected
          ? Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: Color(0xFF001F3F),
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}

class _SignInActionButton extends StatelessWidget {
  final String selectedRole;
  const _SignInActionButton({required this.selectedRole});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          debugPrint('Sign In pressed. Selected Role: $selectedRole');
          // Clear any active SnackBars so overlay does not block touch inputs
          ScaffoldMessenger.of(context).clearSnackBars();
          
          final role = selectedRole.trim();
          if (role == 'Farmer') {
            ChatConnectionService().loginAsRole(UserRole.farmer);
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const FarmerHomeScreen()),
              (route) => false,
            );
          } else if (role == 'Expert') {
            ChatConnectionService().loginAsRole(UserRole.expert);
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const ExpertHomeScreen()),
              (route) => false,
            );
          } else if (role == 'Admin') {
            ChatConnectionService().loginAsRole(UserRole.admin);
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const AdminHomeScreen()),
              (route) => false,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF001F3F),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Sign In',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: const TextSpan(
          text: "Don't have an account? ",
          style: TextStyle(color: Color(0xFF757575)),
          children: [
            TextSpan(
              text: 'Request Access',
              style: TextStyle(
                color: Color(0xFF001F3F),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandingFooterCard extends StatelessWidget {
  const _BrandingFooterCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        border: Border.all(color: const Color(0xFFF5F5F5)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          const Text(
            'RELIABLE DATA FOR PRECISION AGRI',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9E9E9E),
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Analytical dashboard wireframe placeholder v1.0.4',
            style: TextStyle(fontSize: 10, color: Color(0xFFBDBDBD)),
          ),
          const SizedBox(height: 24),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE0E0E0), width: 2),
            ),
            child: const Icon(LucideIcons.lineChart, size: 40, color: Color(0xFFBDBDBD)),
          ),
        ],
      ),
    );
  }
}

class _VersionFooter extends StatelessWidget {
  const _VersionFooter();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('v2.4.0-stable', style: TextStyle(fontSize: 10, color: Color(0xFFBDBDBD))),
        Text('© 2024 Bhumitra Systems', style: TextStyle(fontSize: 10, color: Color(0xFFBDBDBD))),
      ],
    );
  }
}
