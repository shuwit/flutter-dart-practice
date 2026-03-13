import '../widgets/custom_font.dart';
import '../screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatar,
    this.postImage, // Add post image
    this.numOfLikes = 0, // Add likes
  });

  final String name;
  final String post;
  final String description;
  final String? avatar;
  final String? postImage; // Optional post image
  final int numOfLikes; // Number of likes

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to DetailScreen when notification is tapped
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: description,
              date: 'Just now', // You can customize this
              numOfLikes: numOfLikes,
              imageUrl: postImage ?? '',
              profileImageUrl: avatar ?? '',
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        color: Colors.transparent, // Makes the entire area tappable
        child: Row(
          children: [
            // Avatar with image or person icon fallback
            avatar != null && avatar!.isNotEmpty
                ? CircleAvatar(
                    radius: ScreenUtil().setSp(25),
                    backgroundImage: avatar!.startsWith('assets/')
                        ? AssetImage(avatar!) as ImageProvider
                        : NetworkImage(avatar!),
                  )
                : CircleAvatar(
                    radius: ScreenUtil().setSp(25),
                    backgroundColor: Colors.grey[300],
                    child: Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(30),
                      color: Colors.grey[600],
                    ),
                  ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: name,
                    fontSize: ScreenUtil().setSp(16),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomFont(
                    text: post,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[700]!,
                  ),
                  CustomFont(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[600]!,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
            ), // Added arrow to indicate clickable
          ],
        ),
      ),
    );
  }
}
