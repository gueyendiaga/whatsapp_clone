import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/constants/app_sizes.dart';
import 'package:whatsapp_clone/presentation/pages/calls_page.dart';
import 'package:whatsapp_clone/presentation/pages/chats_page.dart';
import 'package:whatsapp_clone/presentation/pages/communities_page.dart';
import 'package:whatsapp_clone/presentation/pages/news_page.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final _pages = [
    const ChatsPage(),
    const NewsPage(),
    const CommunitiesPage(),
    const CallsPage(),
  ];

  // _pages[0] => ChatsPage(),
  // _pages[1] => NewsPage(),
  // _pages[2] => CommunitiesPage(),
  // _pages[3] => CallsPage(),

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _appBar(),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.primary,
        onDestinationSelected: _onItemTapped,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.chat, size: AppSizes.iconXL),
            label: 'Discussions',
          ),
          NavigationDestination(
            icon: Icon(Icons.circle_sharp),
            label: 'Actus',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_2_outlined),
            label: 'Communautés',
          ),
          NavigationDestination(
            icon: Icon(Icons.phone_outlined),
            label: 'Appels',
          ),
        ],

      )
    );
  }

  _appBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      centerTitle: false,
      title: Text(
        "WhatsApp",
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
          fontSize: 26
        )
      ),

      // 
      actions: [
        // Galery Icon
        IconButton(
          onPressed: ()=> {
            print('Clicked me !')
          },
          icon: Icon(Icons.camera_alt_outlined, size: AppSizes.iconXL)
        ),
        // More Icon
        PopupMenuButton<String>(
          color: AppColors.white,
          icon: Icon(Icons.more_vert, color: AppColors.black, size: AppSizes.iconXL),
          onSelected: (String result) {
            print('You selected: $result');
          },
          itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
            const PopupMenuItem<String>(
              value: 'New group',
              child: Text('Nouveau groupe'),
            ),
            const PopupMenuItem<String>(
              value: 'Settings',
              child: Text('Nouvelles diffusions'),
            ),
            const PopupMenuItem<String>(
              value: 'Appareils connectés',
              child: Text('Appareils connectés'),
            ),
            const PopupMenuItem<String>(
              value: 'Appareils connectés',
              child: Text('Important'),
            ),
            const PopupMenuItem<String>(
              value: 'Appareils connectés',
              child: Text('Tout lire'),
            ),
            const PopupMenuItem<String>(
              value: 'settings',
              child: Text('Paramètres'),
            ),
          ],
        ),

        // Profile Icon
        Padding(
          padding: EdgeInsets.only(right: AppSizes.medium),
          child: CircleAvatar(
            backgroundImage: AssetImage(AppAssets.profileIcon),
            radius: AppSizes.iconSM,
          ),
        ),
      ],
    );
  }


  Widget _body() {
    return Container();
  }
}