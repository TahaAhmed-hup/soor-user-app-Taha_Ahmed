import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/const/app_icons.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/features/chat/data/mock_messages.dart';
import 'package:soor_user_app/features/chat/data/models/message_model.dart';
import 'package:soor_user_app/features/chat/presentation/widgets/chat_bubble.dart';
import 'package:soor_user_app/features/chat/presentation/widgets/chat_input_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  late List<MessageModel> _messages;

  @override
  void initState() {
    super.initState();
    _messages = List.from(MockMessages.messages);
  }

  void _sendMessage() {
    final text = _messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        MessageModel(
          text: text,
          time: DateFormat('HH:mm').format(DateTime.now()),
          senderName: 'Soor',
          isMine: true,
        ),
      );
    });

    _messageController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: BasicAppBar(
        title: SvgPicture.asset(AppIcons.smalLogo, width: 90.w),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.call, color: Colors.blue, size: 22.sp),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Text(
                      'لا توجد رسائل حتى الآن',
                      style: TextStyle(fontSize: 14.sp),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.all(16.w),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: ChatBubble(messages: _messages[index]),
                      );
                    },
                  ),
          ),
          ChatInputBar(controller: _messageController, onSend: _sendMessage),
        ],
      ),
    );
  }
}
