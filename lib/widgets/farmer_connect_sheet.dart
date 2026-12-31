import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/conversation.dart';
import '../models/user_profile.dart';
import '../services/chat_connection_service.dart';
import '../chat_detail_screen.dart';

class FarmerConnectSheet extends StatefulWidget {
  final Function(Conversation newConversation)? onConnected;

  const FarmerConnectSheet({
    super.key,
    this.onConnected,
  });

  static Future<void> show(BuildContext context, {Function(Conversation)? onConnected}) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: FarmerConnectSheet(onConnected: onConnected),
      ),
    );
  }

  @override
  State<FarmerConnectSheet> createState() => _FarmerConnectSheetState();
}

class _FarmerConnectSheetState extends State<FarmerConnectSheet> {
  final TextEditingController _codeController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  String? _errorMessage;
  UserProfile? _connectedExpert;
  Conversation? _createdConversation;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _handleConnect() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final service = ChatConnectionService();
    final result = await service.validateAndConnectWithCode(_codeController.text);

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      if (result.isSuccess) {
        _connectedExpert = result.expert;
        _createdConversation = result.conversation;
      } else {
        _errorMessage = result.errorMessage;
      }
    });
  }

  void _startChat() {
    if (_createdConversation == null) return;

    Navigator.pop(context); // Close bottom sheet

    if (widget.onConnected != null) {
      widget.onConnected!(_createdConversation!);
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatDetailScreen(
          conversationId: _createdConversation!.id,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Modal Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F4F8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(LucideIcons.userPlus, color: Color(0xFF001F3F), size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Connect with Expert',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF001F3F),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(LucideIcons.x, color: Colors.grey, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Enter the unique connection code provided by your designated agronomist or extension officer.',
              style: TextStyle(color: Colors.grey[600], fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 24),

            // SUCCESS STATE: Show connected expert profile
            if (_connectedExpert != null) ...[
              _buildSuccessView(_connectedExpert!),
            ] else ...[
              // INPUT & FORM STATE
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Connection Code',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Color(0xFF001F3F),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _codeController,
                      textCapitalization: TextCapitalization.characters,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.4,
                        fontFamily: 'monospace',
                        color: Color(0xFF001F3F),
                      ),
                      decoration: InputDecoration(
                        hintText: 'e.g. BHUMI-AMIT-9921',
                        hintStyle: TextStyle(color: Colors.grey[400], letterSpacing: 1.0),
                        prefixIcon: const Icon(LucideIcons.shieldCheck, color: Color(0xFF001F3F)),
                        suffixIcon: _codeController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(LucideIcons.x, size: 16),
                                onPressed: () {
                                  setState(() {
                                    _codeController.clear();
                                    _errorMessage = null;
                                  });
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: const Color(0xFFF8F9FA),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Color(0xFF001F3F), width: 1.5),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a code';
                        }
                        if (value.trim().length < 6) {
                          return 'Code must be at least 6 characters';
                        }
                        return null;
                      },
                    ),

                    // ERROR MESSAGE BANNER
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0F0),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFFFCDD2)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(LucideIcons.alertTriangle, color: Colors.red, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _errorMessage!,
                                style: const TextStyle(color: Color(0xFFB71C1C), fontSize: 12, height: 1.3),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 20),

                    // CONNECT BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleConnect,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF001F3F),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(LucideIcons.link, size: 18),
                                  SizedBox(width: 8),
                                  Text(
                                    'CONNECT WITH EXPERT',
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ],
                              ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // SAMPLE CODES HELPER (for quick frontend testing)
                    const Text(
                      'AVAILABLE DEMO EXPERT CODES (TAP TO TRY):',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildCodeChip('BHUMI-AMIT-9921', 'Dr. Amit (Cereals)'),
                        _buildCodeChip('BHUMI-PRIYA-4012', 'Dr. Priya (Pathology)'),
                        _buildCodeChip('BHUMI-SAHIL-1104', 'Prof. Sahil (Irrigation)'),
                        _buildCodeChip('BHUMI-IYER-5530', 'Ms. Iyer (Organic)'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCodeChip(String code, String label) {
    return ActionChip(
      label: Text(
        '$code ($label)',
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
      ),
      backgroundColor: const Color(0xFFF0F4F8),
      side: const BorderSide(color: Color(0xFFD4E3F3)),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      onPressed: () {
        setState(() {
          _codeController.text = code;
          _errorMessage = null;
        });
      },
    );
  }

  Widget _buildSuccessView(UserProfile expert) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF0FFF4),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green.withAlpha(80)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        expert.name[0],
                        style: const TextStyle(
                          color: Color(0xFF001F3F),
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                expert.name,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF001F3F),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(LucideIcons.checkCheck, color: Colors.green, size: 18),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          expert.titleOrCrop,
                          style: TextStyle(color: Colors.grey[700], fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(LucideIcons.star, color: Colors.orange, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              '${expert.rating} • ${expert.experience}',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(LucideIcons.mapPin, size: 14, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        expert.location,
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: _startChat,
            icon: const Icon(LucideIcons.messageSquare, size: 18),
            label: const Text(
              'START CONSULTATION CHAT',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF001F3F),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }
}
