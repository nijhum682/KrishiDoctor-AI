enum ChatSender { user, ai, system }

class ChatMessage {
  final String id;
  final ChatSender sender;
  final String textBn;
  final DateTime timestamp;
  final bool hasAudio;
  final String? audioPath;
  final List<String>? actionSuggestions;

  ChatMessage({
    required this.id,
    required this.sender,
    required this.textBn,
    DateTime? timestamp,
    this.hasAudio = false,
    this.audioPath,
    this.actionSuggestions,
  }) : timestamp = timestamp ?? DateTime.now();
}
