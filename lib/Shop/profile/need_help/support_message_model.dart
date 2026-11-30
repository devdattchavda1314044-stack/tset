import 'package:flutter/foundation.dart';

/// Delivery state kept on the model so a real-time transport can be attached
/// later without changing the UI or the stored message shape.
enum SupportMessageDelivery { localOnly, queued, delivered }

/// Local support message. No backend is wired up, so new messages start as
/// [SupportMessageDelivery.localOnly].
class SupportMessage {
  SupportMessage({
    String? id,
    required this.text,
    required this.isFromUser,
    DateTime? sentAt,
    this.delivery = SupportMessageDelivery.localOnly,
    this.remoteId,
  })  : id = id ?? 'local-${(sentAt ?? DateTime.now()).microsecondsSinceEpoch}',
        sentAt = sentAt ?? DateTime.now();

  final String id;
  final String text;
  final bool isFromUser;
  final DateTime sentAt;
  final SupportMessageDelivery delivery;
  final String? remoteId;

  String get timeLabel {
    final String hours = sentAt.hour.toString().padLeft(2, '0');
    final String minutes = sentAt.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'text': text,
        'isFromUser': isFromUser,
        'sentAt': sentAt.toIso8601String(),
        'delivery': delivery.name,
        if (remoteId != null) 'remoteId': remoteId,
      };

  factory SupportMessage.fromJson(Map<String, dynamic> json) {
    return SupportMessage(
      id: json['id'] as String?,
      text: (json['text'] as String?) ?? '',
      isFromUser: json['isFromUser'] == true,
      sentAt: DateTime.tryParse((json['sentAt'] as String?) ?? '') ??
          DateTime.now(),
      delivery: SupportMessageDelivery.values.firstWhere(
        (SupportMessageDelivery value) =>
            value.name == json['delivery'],
        orElse: () => SupportMessageDelivery.localOnly,
      ),
      remoteId: json['remoteId'] as String?,
    );
  }
}

/// Single source of truth for the support conversation.
///
/// Lives for the app session, so closing and reopening the sheet preserves the
/// chat. A future chat service can replace [addUserMessage]'s local append.
class SupportChatController extends ChangeNotifier {
  SupportChatController._() {
    _messages.add(
      SupportMessage(
        id: 'welcome',
        text: 'Hi there! How can we help you today? Describe your issue below '
            'and a support teammate will take a look.',
        isFromUser: false,
      ),
    );
  }

  static final SupportChatController instance = SupportChatController._();

  final List<SupportMessage> _messages = <SupportMessage>[];

  List<SupportMessage> get messages => List<SupportMessage>.unmodifiable(_messages);

  void addUserMessage(String text) {
    final String trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _messages.add(SupportMessage(text: trimmed, isFromUser: true));
    notifyListeners();
  }
}
