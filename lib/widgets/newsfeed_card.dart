import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;

  final String? avatar;
  final String? image;
  final String? commentAvatar;

  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;

  final bool hasImage;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.avatar,
    this.image,
    this.commentAvatar,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.hasImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: image ?? '',
              profileImageUrl: avatar ?? '',
            ),
          ),
        );
      },
      child: Card(
        color: const Color.fromARGB(255, 251, 212, 212),
        margin: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(20),
                    backgroundImage: avatar != null
                        ? (avatar!.startsWith('assets/')
                              ? AssetImage(avatar!)
                              : NetworkImage(avatar!) as ImageProvider)
                        : null,
                    child: avatar == null ? const Icon(Icons.person) : null,
                  ),

                  SizedBox(width: ScreenUtil().setWidth(10)),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(15),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              CustomFont(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),

              SizedBox(height: ScreenUtil().setHeight(8)),

              if (hasImage && image != null)
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 300.h),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(ScreenUtil().setSp(10)),
                    child: image!.startsWith('assets/')
                        ? Image.asset(
                            image!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 200.h,
                                color: Colors.grey[300],
                                child: Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    size: 50.sp,
                                    color: Colors.grey,
                                  ),
                                ),
                              );
                            },
                          )
                        : Image.network(
                            image!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                height: 200.h,
                                color: Colors.grey[200],
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: FB_DARK_PRIMARY,
                                    value:
                                        loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                  .cumulativeBytesLoaded /
                                              loadingProgress
                                                  .expectedTotalBytes!
                                        : null,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 200.h,
                                color: Colors.grey[300],
                                child: Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    size: 50.sp,
                                    color: Colors.grey,
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.emoji_emotions_rounded,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.comment_outlined,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: numOfComments.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share_outlined,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: numOfShares.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(15),
                    backgroundImage: commentAvatar != null
                        ? (commentAvatar!.startsWith('assets/')
                              ? AssetImage(commentAvatar!)
                              : NetworkImage(commentAvatar!) as ImageProvider)
                        : null,
                    child: commentAvatar == null
                        ? Icon(Icons.person, size: ScreenUtil().setSp(15))
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(
                          ScreenUtil().setSp(10),
                        ),
                      ),
                      child: CustomFont(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              CustomFont(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 130, 130, 130),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
