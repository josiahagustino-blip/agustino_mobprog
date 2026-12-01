import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiatchon_mobprog/widgets/custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.avatarImage,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? avatarImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setWidth(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: avatarImage != null
                    ? NetworkImage(avatarImage!)
                    : null,
                radius: ScreenUtil().setWidth(25),
              ),
              SizedBox(width: ScreenUtil().setWidth(10)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: userName,
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(15)),
          CustomText(
            text: postContent,
            fontSize: ScreenUtil().setSp(14),
            color: Colors.black,
          ),
          SizedBox(height: ScreenUtil().setHeight(15)),
          Row(
            children: [
              Icon(Icons.thumb_up, color: Colors.blue),
              SizedBox(width: ScreenUtil().setWidth(5)),
              CustomText(
                text: numOfLikes.toString(),
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey,
              ),
            ],
          ),
          Divider(),
        ],
      ),
    );
  }
}