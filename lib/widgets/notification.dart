import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiatchon_mobprog/widgets/custom_text.dart';
import 'package:quiatchon_mobprog/constants.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.time = 'Just now',
    this.isUnread = false,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final String time;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isUnread ? Colors.blue.withOpacity(0.08) : Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(15),
        vertical: ScreenUtil().setHeight(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setWidth(24),
            backgroundColor: Colors.grey[300],
            backgroundImage:
                avatarImage != null ? AssetImage(avatarImage!) : null,
            child: avatarImage == null ? const Icon(Icons.person) : null,
          ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: '$post • $time',
                  fontSize: ScreenUtil().setSp(11),
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          if (isUnread)
            Padding(
              padding: EdgeInsets.only(top: ScreenUtil().setHeight(8)),
              child: Icon(
                Icons.circle,
                size: ScreenUtil().setSp(10),
                color: Colors.blue,
              ),
            ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}