import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:school_app/config/app_color.dart';

import '../network/api/api_chat_provider.dart';


class AiChatbotScreen extends StatefulWidget {
  const AiChatbotScreen({super.key});

  @override
  State<AiChatbotScreen> createState() => _AiChatbotScreenState();
}

class _AiChatbotScreenState extends State<AiChatbotScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late AnimationController _rotationController;
  bool _isFakeLoading = false;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSendMessage(ChatProvider provider, [String? quickText]) async {
    final text = quickText ?? _controller.text.trim();
    if (text.isNotEmpty && !provider.isLoading && !_isFakeLoading) {
      if (quickText == null) _controller.clear();

      setState(() => _isFakeLoading = true);
      _scrollToBottom();

      await Future.delayed(const Duration(seconds: 4));

      provider.sendMessage(text);
      setState(() => _isFakeLoading = false);
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isLoading = chatProvider.isLoading || _isFakeLoading;

    if (isLoading) {
      _rotationController.repeat();
    } else {
      _rotationController.stop();
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: isDark
          ? AppColor.backgroundColor
          : const Color(0xFFFBFBFB),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColor.lightGold,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        title: const Text(
          'NJU AI ASSISTANT',
          style: TextStyle(
            color: AppColor.lightGold,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => chatProvider.clearChat(),
            icon: const Icon(
              Icons.delete_sweep_outlined,
              color: AppColor.lightGold,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: chatProvider.messages.isEmpty && !isLoading
                  ? _buildWelcomeScreen(isDark)
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 15,
                      ),
                      itemCount:
                          chatProvider.messages.length + (isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == chatProvider.messages.length) {
                          return _buildTypingIndicator(isDark);
                        }
                        final msg = chatProvider.messages[index];
                        return _buildChatBubble(
                          msg['content']!,
                          msg['role'] == 'user',
                          isDark,
                        );
                      },
                    ),
            ),
            if (!isLoading) _buildQuickActions(chatProvider),
            _buildInputArea(isDark, chatProvider, isLoading),
          ],
        ),
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isUser, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
              radius: 18,
              child: Lottie.asset(
                'assets/tottie/robot.json',
                width: 25,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.android, size: 20),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              decoration: BoxDecoration(
                color: isUser
                    ? AppColor.primaryColor
                    : (isDark ? AppColor.surfaceColor : Colors.white),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                border: isUser ? null : Border.all(color: AppColor.glassBorder),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                text,
                style: TextStyle(
                  color: isUser
                      ? Colors.white
                      : (isDark ? Colors.white : Colors.black87),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
            radius: 18,
            child: Lottie.asset('assets/tottie/robot.json', width: 25),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isDark ? AppColor.surfaceColor : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColor.glassBorder),
            ),
            child: Lottie.asset(
              'assets/tottie/robot.json',
              width: 30,
              height: 20,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea(bool isDark, ChatProvider provider, bool isLoading) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 10 : 25,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.05)
                      : Colors.grey[100],
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isLoading
                        ? Colors.transparent
                        : AppColor.glassBorder,
                  ),
                ),
                child: TextField(
                  controller: _controller,
                  enabled: !isLoading,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    hintText: isLoading ? 'Thinking...' : 'Ask me anything...',
                    hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  onSubmitted: (_) => _handleSendMessage(provider),
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: isLoading ? null : () => _handleSendMessage(provider),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isLoading
                      ? LinearGradient(
                          colors: [Colors.grey, Colors.grey.shade400],
                        )
                      : BrandGradient.luxury,
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: isLoading
                      ? RotationTransition(
                          key: const ValueKey('loading'),
                          turns: _rotationController,
                          child: const Icon(
                            Icons.hourglass_empty,
                            color: AppColor.lightGold,
                            size: 22,
                          ),
                        )
                      : const Icon(
                          key: ValueKey('send'),
                          Icons.send_rounded,
                          color: AppColor.lightGold,
                          size: 22,
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeScreen(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/tottie/robot.json', width: 200),
          const SizedBox(height: 15),
          Text(
            "Hello! I am your NJU Assistant.",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: isDark ? AppColor.lightGold : AppColor.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(ChatProvider provider) {
    final List<Map<String, String>> actions = [
      {"label": "📍 Location", "val": "Location"},
      {"label": "📞 Contact", "val": "Phone Number"},
      {"label": "🌐 Website", "val": "official website"},
      {"label": "⏰ Hours", "val": "office time"},
    ];

    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: actions.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              label: Text(
                actions[index]["label"]!,
                style: const TextStyle(color: AppColor.lightGold, fontSize: 12),
              ),
              backgroundColor: AppColor.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              onPressed: () =>
                  _handleSendMessage(provider, actions[index]["val"]),
            ),
          );
        },
      ),
    );
  }
}
