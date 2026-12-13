import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/chat_message_model.dart';
import '../../data/services/ai_knowledge_engine.dart';
import '../../data/services/voice_service.dart';

class ChatProvider with ChangeNotifier {
  final Uuid _uuid = const Uuid();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  bool _isAudioPlaying = false;
  String? _currentlyPlayingId;

  ChatProvider() {
    _initWelcomeMessage();
  }

  List<ChatMessage> get messages => _messages;
  bool get isTyping => _isTyping;
  bool get isAudioPlaying => _isAudioPlaying;
  String? get currentlyPlayingId => _currentlyPlayingId;

  void _initWelcomeMessage() {
    _messages.add(
      ChatMessage(
        id: 'msg_welcome',
        sender: ChatSender.ai,
        textBn: 'আসসালামু আলাইকুম! Hello! আমি আপনার "কৃষি ডাক্তার" স্মার্ট সহকারী।\n'
            'আপনি যেকোনো ভাষায় (English, বাংলা, বাংলিশ) ফসল, রোগবালাই, সার ও বালাইনাশক সম্পর্কে প্রশ্ন করতে পারেন।',
        actionSuggestions: [
          'How to cultivate dragon fruit?',
          'Do you know English?',
          'ধানের ব্লাস্ট রোগের লক্ষণ ও ওষুধ কী?',
          'How much fertilizer for 1 Bigha?',
        ],
      ),
    );
  }

  Future<void> sendMessage(String text) async {
    final cleanText = text.trim();
    if (cleanText.isEmpty) return;

    final userMsg = ChatMessage(
      id: _uuid.v4(),
      sender: ChatSender.user,
      textBn: cleanText,
    );
    _messages.add(userMsg);
    _isTyping = true;
    notifyListeners();

    // Build recent conversation history for agentic context
    final recentHistory = _messages
        .where((m) => m.id != 'msg_welcome' && m.id != userMsg.id)
        .toList();
    final trimmedHistory = recentHistory.length > 6
        ? recentHistory.sublist(recentHistory.length - 6)
        : recentHistory;
    final historyPayload = trimmedHistory
        .map((m) => {
              'role': m.sender == ChatSender.user ? 'user' : 'assistant',
              'text': m.textBn,
            })
        .toList();

    final detectedLang = AiKnowledgeEngine.detectLanguage(cleanText);
    final reply = await AiKnowledgeEngine.processQueryAsync(
      cleanText,
      history: historyPayload,
    );

    final aiMsg = ChatMessage(
      id: _uuid.v4(),
      sender: ChatSender.ai,
      textBn: reply,
      hasAudio: true,
      actionSuggestions: _generateSuggestions(cleanText, detectedLang),
    );

    _messages.add(aiMsg);
    _isTyping = false;
    notifyListeners();
  }

  void toggleAudioPlayback(String messageId, String text) {
    if (_currentlyPlayingId == messageId && _isAudioPlaying) {
      _isAudioPlaying = false;
      _currentlyPlayingId = null;
      VoiceService.stop();
    } else {
      _isAudioPlaying = true;
      _currentlyPlayingId = messageId;
      final isEng = AiKnowledgeEngine.isEnglishText(text);
      VoiceService.speak(text: text, lang: isEng ? 'en' : 'bn');
    }
    notifyListeners();
  }

  List<String> _generateSuggestions(String query, QueryLanguage langType) {
    final lower = query.toLowerCase();
    if (langType == QueryLanguage.english) {
      if (lower.contains('dragon')) {
        return ['Fertilizer for Dragon Fruit', 'Pruning Dragon Fruit cactus', 'Mushroom cultivation'];
      } else if (lower.contains('rice') || lower.contains('blast')) {
        return ['How to treat Rice Stem Borer?', 'Urea dosage for Paddy', 'Brown spot cure'];
      } else if (lower.contains('potato')) {
        return ['Potato Early Blight vs Late Blight', 'How to prevent Potato Scab', 'Fertilizer for Potato'];
      }
      return ['How to cultivate dragon fruit?', 'Fertilizer chart for 1 Bigha', 'Weather Spray Advisory', 'Organic pest control'];
    }

    if (langType == QueryLanguage.banglish) {
      if (lower.contains('dragon')) {
        return ['Dragon foler sar matra koto?', 'Strawberry chash kivabe korbo?', 'Mushroom chash poddhoti'];
      } else if (lower.contains('dhan') || lower.contains('blast')) {
        return ['Dhane majra pokar osudh ki?', '1 bighay dhaner sar koto lagbe?', 'Dhaner badami dag kivabe sarabo?'];
      } else if (lower.contains('alu') || lower.contains('dhosa')) {
        return ['Alur nabi dhosa rog kivabe thik korbo?', 'Alur folon baranor sar ki?', 'Ajke spray kora jabe ki?'];
      }
      return ['Dhaner blast rog kivabe sarabo?', '1 bighay sar er hishab koto?', 'Dragon fol chash poddhoti', 'Ajke spray kora jabe ki?'];
    }

    if (lower.contains('ড্রাগন') || lower.contains('dragon')) {
      return ['ড্রাগন ফলের সার প্রয়োগ', 'স্ট্রবেরি চাষ পদ্ধতি', 'মাশরুম চাষ'];
    } else if (lower.contains('ধান') || lower.contains('dhan')) {
      return ['ধানে মাজরা পোকার সমাধান কী?', 'ইউরিয়া সারের কিস্তি', 'ধানের বাদামী দাগের প্রতিকার'];
    } else if (lower.contains('আলু') || lower.contains('alu')) {
      return ['আলুর আগাম ধসার লক্ষণ', 'আলুর ফলন বাড়ানোর সার', 'আলুর নাবি ধসা প্রতিরোধ'];
    }
    return ['ড্রাগন ফল চাষ পদ্ধতি', '১ বিঘায় সারের হিসাব', 'আজ স্প্রে করা যাবে কি?'];
  }
}
