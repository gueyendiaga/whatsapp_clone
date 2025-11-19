import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:whatsapp_clone/data/datasource/chatlist.dart';
import 'package:whatsapp_clone/presentation/widgets/search_widget.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/chat_item_widget.dart';

class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: null,
      body: Container(
        margin: EdgeInsets.all(AppSizes.medium),
        child: Column(
          children: [
            SearchBarWidget(
              onChanged: (query) {
                debugPrint('Search query: $query');
              },
            ),
            Expanded(
              child: ListView.builder(
                itemCount: chatList.length,
                itemBuilder: (context, index) {
                  //final chat = chatList[index];
                  final chat = chatList.elementAt(index);
                  return ChatItemWidget(chat: chat);
                }
              )
            )
            //SvgPicture.asset(AppAssets.flag),
          ],
        ),
      ),
    );
  }
}