import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/chat_message_model.dart';
import '../../../data/services/ai_knowledge_engine.dart';
import '../../providers/chat_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/subscription_provider.dart';
import '../../widgets/app_background.dart';
import '../bdapps/paywall_screen.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isListeningVoice = false;

  @override
  void dispose() {
    _textController.dispose();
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

  void _sendMessage([String? textToSend]) {
    final text = textToSend ?? _textController.text.trim();
    if (text.isEmpty) return;

    _textController.clear();
    context.read<ChatProvider>().sendMessage(text);
    _scrollToBottom();
  }

  void _simulateVoiceInput() async {
    setState(() => _isListeningVoice = true);

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isListeningVoice = false);
      final isBn = context.read<LanguageProvider>().isBangla;
      _sendMessage(isBn ? 'ধানের ব্লাস্ট রোগের লক্ষণ ও ওষুধ কী?' : 'How to prevent rice blast disease?');
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    final subProvider = context.watch<SubscriptionProvider>();
    final langProvider = context.watch<LanguageProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.smart_toy, size: 20),
            const SizedBox(width: 8),
            Text(langProvider.tr('chatTitle'), style: const TextStyle(fontSize: 16)),
          ],
        ),
        actions: [
          if (!subProvider.isPremium)
            TextButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallScreen()));
              },
              icon: const Icon(Icons.workspace_premium, color: AppColors.gold, size: 18),
              label: const Text('PRO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
            ),
        ],
      ),
      body: AppBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              children: [
              // Chat Messages List
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(14),
                  itemCount: chatProvider.messages.length + (chatProvider.isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == chatProvider.messages.length && chatProvider.isTyping) {
                      return _buildTypingIndicator();
                    }

                    final msg = chatProvider.messages[index];
                    return _buildMessageBubble(msg, chatProvider);
                  },
                ),
              ),

              // Listening Voice Banner
              if (_isListeningVoice)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  color: AppColors.primaryGreen,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.mic, color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        langProvider.isBangla ? 'শুনছি... কথা বলুন' : 'Listening... Speak now',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ],
                  ),
                ),

              // Input Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(15),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          _isListeningVoice ? Icons.mic : Icons.mic_none,
                          color: _isListeningVoice ? Colors.red : AppColors.primaryGreen,
                        ),
                        onPressed: _simulateVoiceInput,
                        tooltip: 'Voice Input',
                      ),
                      Expanded(
                        child: TextField(
                          controller: _textController,
                          decoration: InputDecoration(
                            hintText: langProvider.tr('chatInputHint'),
                            hintStyle: const TextStyle(fontSize: 12),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: AppColors.scaffoldBg,
                          ),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                      const SizedBox(width: 6),
                      IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.primaryGreen,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.send, size: 18),
                        onPressed: () => _sendMessage(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }

  Widget _buildMessageBubble(ChatMessage msg, ChatProvider provider) {
    final isUser = msg.sender == ChatSender.user;
    final isEng = AiKnowledgeEngine.isEnglishText(msg.textBn);
    final langProvider = context.watch<LanguageProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser)
                Container(
                  margin: const EdgeInsets.only(right: 8, top: 2),
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.psychology, color: Colors.white, size: 14),
                ),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isUser ? AppColors.primaryGreen : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(14),
                      topRight: const Radius.circular(14),
                      bottomLeft: Radius.circular(isUser ? 14 : 0),
                      bottomRight: Radius.circular(isUser ? 0 : 14),
                    ),
                    border: isUser ? null : Border.all(color: AppColors.dividerColor),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.shadowColor,
                        blurRadius: 3,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFormattedText(msg.textBn, isUser),
                      if (msg.hasAudio) ...[
                        const SizedBox(height: 8),
                        InkWell(
                          onTap: () => provider.toggleAudioPlayback(msg.id, msg.textBn),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.lightGreenBg,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  provider.isAudioPlaying && provider.currentlyPlayingId == msg.id
                                      ? Icons.pause
                                      : Icons.volume_up,
                                  color: AppColors.primaryGreen,
                                  size: 15,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  provider.isAudioPlaying && provider.currentlyPlayingId == msg.id
                                      ? langProvider.tr('playingVoice')
                                      : (isEng ? '🔊 Listen Voice' : '🔊 বাংলা ভয়েস শুনুন'),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.primaryGreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (msg.actionSuggestions != null && msg.actionSuggestions!.isNotEmpty) ...[
            const SizedBox(height: 6),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: msg.actionSuggestions!.map((s) {
                  final cleanSuggestion = s.replaceAll('**', '');
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ActionChip(
                      label: Text(cleanSuggestion, style: const TextStyle(fontSize: 11, color: AppColors.primaryGreen)),
                      backgroundColor: AppColors.lightGreenBg,
                      side: BorderSide(color: AppColors.primaryLight.withAlpha(80)),
                      onPressed: () => _sendMessage(cleanSuggestion),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFormattedText(String text, bool isUser) {
    final spans = <TextSpan>[];
    final regex = RegExp(r'\*\*(.*?)\*\*');
    int lastMatchEnd = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > lastMatchEnd) {
        spans.add(TextSpan(
          text: text.substring(lastMatchEnd, match.start),
          style: TextStyle(
            color: isUser ? Colors.white : AppColors.darkText,
            fontSize: 13,
            height: 1.4,
          ),
        ));
      }
      spans.add(TextSpan(
        text: match.group(1),
        style: TextStyle(
          color: isUser ? Colors.white : AppColors.darkText,
          fontWeight: FontWeight.bold,
          fontSize: 13,
          height: 1.4,
        ),
      ));
      lastMatchEnd = match.end;
    }

    if (lastMatchEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastMatchEnd),
        style: TextStyle(
          color: isUser ? Colors.white : AppColors.darkText,
          fontSize: 13,
          height: 1.4,
        ),
      ));
    }

    return RichText(
      text: TextSpan(children: spans),
    );
  }

  Widget _buildTypingIndicator() {
    final langProvider = context.watch<LanguageProvider>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: const BoxDecoration(
              color: AppColors.primaryGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.psychology, color: Colors.white, size: 14),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.dividerColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 10,
                  height: 10,
                  child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primaryGreen),
                ),
                const SizedBox(width: 8),
                Text(
                  langProvider.isBangla ? 'উত্তর তৈরি হচ্ছে...' : 'Generating response...',
                  style: const TextStyle(fontSize: 11, color: AppColors.mediumText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
