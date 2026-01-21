class ChatMessage {
  final String text;
  final bool isUser;
  final Map<String, dynamic>? tutorial;

  ChatMessage({required this.text, required this.isUser, this.tutorial});
}
