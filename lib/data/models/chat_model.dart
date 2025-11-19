import '../enums/message_type_enum.dart';

class ChatModel {
  final String name;
  final String message;
  final String time;
  final String avatar;
  final bool isRead;
  final int unreadCount;
  final bool isOnline;
  final bool isGroup;
  final MessageType type;

  ChatModel({
    required this.name,
    required this.message,
    required this.time,
    required this.avatar,
    this.isRead = false,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isGroup = false,
    this.type = MessageType.text,
  });
}