import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soor_user_app/core/widgets/basic_app_bar.dart';
import 'package:soor_user_app/features/chat/data/mock_chats.dart';
import 'package:soor_user_app/features/chat/presentation/widgets/chat_list_item.dart';

class AllChatsScreen extends StatelessWidget {
  const AllChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(
        titleText: 'المحادثات',
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 12.h
        ),
        itemCount: MockChats.chats.length,
        separatorBuilder: (context, index) => SizedBox(height: 10.h,),
        itemBuilder: (context, index) {
          return ChatListItem(
            chat: MockChats.chats[index],
          );
        },
      ),
    );
  }
}