import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';
import 'support_message_bubble.dart';
import 'support_message_model.dart';

/// Lightweight local chat UI. Messages are drawn lazily and kept in the shared
/// [SupportChatController], so they survive closing and reopening the sheet.
class SupportChatSection extends StatefulWidget {
  const SupportChatSection({
    super.key,
    required this.scale,
    required this.maxBodyHeight,
  });

  final double scale;
  final double maxBodyHeight;

  @override
  State<SupportChatSection> createState() => _SupportChatSectionState();
}

class _SupportChatSectionState extends State<SupportChatSection> {
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _inputFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _inputController.dispose();
    _inputFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final String text = _inputController.text;
    if (text.trim().isEmpty) return;

    SupportChatController.instance.addUserMessage(text);
    _inputController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final double scale = widget.scale;
    final double chatHeight = math.max(
      200.0,
      math.min(widget.maxBodyHeight, 820.0 * scale),
    );

    return SizedBox(
      height: chatHeight,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: AnimatedBuilder(
              animation: SupportChatController.instance,
              builder: (BuildContext context, Widget? _) {
                final List<SupportMessage> messages =
                    SupportChatController.instance.messages;
                return ListView.builder(
                  controller: _scrollController,
                  physics: const ClampingScrollPhysics(),
                  padding: EdgeInsets.symmetric(vertical: 14.0 * scale),
                  itemCount: messages.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 14.0 * scale),
                      child: SupportMessageBubble(
                        message: messages[index],
                        scale: scale,
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SizedBox(height: 16.0 * scale),
          Container(
            height: 104.0 * scale,
            padding: EdgeInsets.symmetric(horizontal: 22.0 * scale),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(34.8 * scale),
              border: Border.all(
                color: const Color(0xFFD9DBE2),
                width: 2.16 * scale,
              ),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    focusNode: _inputFocusNode,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                    textAlignVertical: TextAlignVertical.center,
                    style: TextStyle(
                      fontFamily: AppBottomSheetStyle.fontFamily,
                      fontSize: 30.0 * scale,
                      fontWeight: FontWeight.w400,
                      color: AppBottomSheetStyle.titleColor,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      hintStyle: TextStyle(
                        fontFamily: AppBottomSheetStyle.fontFamily,
                        fontSize: 30.0 * scale,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF767C8C),
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _send,
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tightFor(
                    width: 60.0 * scale,
                    height: 60.0 * scale,
                  ),
                  icon: Icon(
                    Icons.send_rounded,
                    size: 38.0 * scale,
                    color: const Color(0xFF328616),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
