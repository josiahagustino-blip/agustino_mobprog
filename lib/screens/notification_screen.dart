import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiatchon_mobprog/widgets/notification.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => NotificationScreenState();
}

class NotificationScreenState extends State<NotificationScreen> {
  static const List<Map<String, dynamic>> _items = [
    {
      'name': 'Bruce Wayne',
      'description': 'liked your post.',
      'post': 'Movie marathon',
      'time': '2m',
      'image': 'assets/images/brucewayne.jpg',
      'unread': true,
    },
    {
      'name': 'Lego Batman',
      'description': 'commented on your post.',
      'post': 'Movie marathon',
      'time': '10m',
      'image': 'assets/images/legobatman.jpg',
      'unread': true,
    },
    {
      'name': 'Lightning McQueen',
      'description': 'shared your post.',
      'post': 'Finished project',
      'time': '1h',
      'image': 'assets/images/mcqueen.jpg',
      'unread': true,
    },
    {
      'name': 'Spider-Man',
      'description': 'sent you a friend request.',
      'post': 'Friend request',
      'time': '3h',
      'image': 'assets/images/spiderman.png',
      'unread': false,
    },
    {
      'name': 'Lego Spider-Man',
      'description': 'liked your photo.',
      'post': 'Your photo',
      'time': '5h',
      'image': 'assets/images/legospiderman.jpg',
      'unread': false,
    },
    {
      'name': 'Iceman',
      'description': 'mentioned you in a comment.',
      'post': 'Gaming night',
      'time': 'Yesterday',
      'image': 'assets/images/iceman.jpg',
      'unread': false,
    },
    {
      'name': 'Superman',
      'description': 'liked your post.',
      'post': 'Finished project',
      'time': 'Yesterday',
      'image': 'assets/images/superman.jpg',
      'unread': false,
    },
    {
      'name': 'Superboy',
      'description': 'commented on your photo.',
      'post': 'Your photo',
      'time': '2d',
      'image': 'assets/images/superboy.jpg',
      'unread': false,
    },
    {
      'name': 'Red Ranger',
      'description': 'sent you a friend request.',
      'post': 'Friend request',
      'time': '3d',
      'image': 'assets/images/red ranger.jpg',
      'unread': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _items.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _items[index];
          return NotificationWidget(
            name: item['name'] as String,
            description: item['description'] as String,
            post: item['post'] as String,
            time: item['time'] as String,
            avatarImage: item['image'] as String,
            isUnread: item['unread'] as bool,
          );
        },
      ),
    );
  }
}