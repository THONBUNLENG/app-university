import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:school_app/config/app_color.dart';
import 'package:school_app/extension/string_extension.dart';

import '../../../network/api/api_chat_provider.dart';
import '../../../sever_url_and_list/list_spp.dart';



class AISupport extends StatefulWidget {
  const AISupport({super.key});

  @override
  State<AISupport> createState() => _AiChatbotScreenState();
}

class _AiChatbotScreenState extends State<AISupport> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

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

  void _handleSendMessage(ChatProvider provider, [String? quickText]) {
    final text = quickText ?? _controller.text.trim();
    if (text.isNotEmpty && !provider.isLoading) {
      provider.sendMessage(text);
      if (quickText == null) _controller.clear();
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(

      resizeToAvoidBottomInset: true,
      backgroundColor: isDark ? AppColor.backgroundColor : const Color(0xFFFBFBFB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        flexibleSpace: Container(decoration: const BoxDecoration(gradient: BrandGradient.luxury)),
        title: Text(
          'NJU AI ASSISTANT'.tr,
          style: TextStyle(color: AppColor.lightGold, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => chatProvider.clearChat(),
            icon: const Icon(Icons.delete_sweep_outlined, color: AppColor.lightGold),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: chatProvider.messages.isEmpty
                  ? _buildWelcomeScreen(isDark)
                  : ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                itemCount: chatProvider.messages.length + (chatProvider.isLoading ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == chatProvider.messages.length) {
                    return _buildTypingIndicator(isDark);
                  }
                  final msg = chatProvider.messages[index];
                  return _buildChatBubble(msg['content']!, msg['role'] == 'user', isDark);
                },
              ),
            ),

            if (!chatProvider.isLoading) _buildQuickActions(chatProvider),

            _buildInputArea(isDark, chatProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(ChatProvider provider) {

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
              label: Text(actions[index]["label"]!,
                  style: const TextStyle(color: AppColor.lightGold, fontSize: 12)),
              backgroundColor: AppColor.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              onPressed: () => _handleSendMessage(provider, actions[index]["val"]),
            ),
          );
        },
      ),
    );
  }


  Widget _buildChatBubble(String text, bool isUser, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
              radius: 18,
              child: Lottie.asset(
                'assets/tottie/robot.json',
                width: 25,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.android, size: 20),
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
                color: isUser ? AppColor.primaryColor : (isDark ? AppColor.surfaceColor : Colors.white),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                border: isUser ? null : Border.all(color: AppColor.glassBorder),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))
                ],
              ),
              child: Text(
                text,
                style: TextStyle(
                  color: isUser ? Colors.white : (isDark ? Colors.white : Colors.black87),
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
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
            radius: 18,
            child: Lottie.asset(
              'assets/tottie/robot.json',
              width: 25,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.android, size: 18),
            ),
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
              errorBuilder: (context, error, stackTrace) => const Text("..."),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeScreen(bool isDark) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Lottie.asset('assets/tottie/robot.json', width: 200),
            const SizedBox(height: 15),
            Text(
              "Hello! I am your NJU Assistant.".tr,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isDark ? AppColor.lightGold : AppColor.primaryColor),
            ),
            const SizedBox(height: 8),
            Text(
              "I can help you with campus info, contacts, and more.".tr,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[500], fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea(bool isDark, ChatProvider provider) {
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
            color: Colors.black.withValues( alpha:isDark ? 0.3 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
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
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey[100],
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: provider.isLoading ? Colors.transparent : AppColor.glassBorder,
                  ),
                ),
                child:TextField(
                  controller: _controller,
                  enabled: !provider.isLoading,
                  style: TextStyle(
                    color: isDark
                        ? (provider.isLoading ? Colors.white54 : Colors.white)
                        : (provider.isLoading ? Colors.black45 : Colors.black87),
                  ),
                  decoration: InputDecoration(
                    hintText: provider.isLoading ? 'Thinking...'.tr : 'Ask me anything...'.tr,
                    hintStyle: TextStyle(
                      color: isDark ? Colors.grey[600] : Colors.grey[500],
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onSubmitted: (_) => _handleSendMessage(provider),
                )
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: provider.isLoading ? null : () => _handleSendMessage(provider),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: provider.isLoading
                      ? LinearGradient(colors: [Colors.grey, Colors.grey.shade400])
                      : BrandGradient.luxury,
                ),
                child: Icon(
                  provider.isLoading ? Icons.hourglass_empty : Icons.send_rounded,
                  color: AppColor.lightGold,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}