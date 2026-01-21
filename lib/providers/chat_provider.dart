import 'package:flutter/material.dart';
import '../models/chat_message.dart';

class ChatProvider extends ChangeNotifier {
  final List<ChatMessage> _messages = [
    ChatMessage(
      text: "Hello! I'm your HR assistant. How can I help you today?",
      isUser: false,
    ),
  ];
  bool _isBotTyping = false;

  List<ChatMessage> get messages => _messages;
  bool get isBotTyping => _isBotTyping;

  void addMessage(ChatMessage message) {
    _messages.add(message);
    notifyListeners();
  }

  void setBotTyping(bool isTyping) {
    _isBotTyping = isTyping;
    notifyListeners();
  }

  void clearMessages() {
    _messages.clear();
    _messages.add(
      ChatMessage(
        text: "Hello! I'm your HR assistant. How can I help you today?",
        isUser: false,
      ),
    );
    notifyListeners();
  }
}
