import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 217, 192, 192),
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          notif.Notification(
            name: 'Dory',
            post: 'Reply to Marlin Post',
            description: 'Reply to Marlin: ill help u find ur son np',
            avatar: 'assets/images/fih.jpg',
            postImage: 'assets/images/nemo.jpg',
            numOfLikes: 45,
          ),
          Divider(),
          notif.Notification(
            name: 'scott',
            post: 'new post',
            description: 'free ticket just go to my concert pls thank you',
            avatar: 'assets/images/ss.png',
            postImage: 'assets/images/travis.jpg',
            numOfLikes: 128,
          ),
          Divider(),
          notif.Notification(
            name: 'i like fish',
            post: 'new post',
            description: 'eat ur vegetable',
            avatar: 'assets/images/uuwe.jpg',
            numOfLikes: 23,
          ),
          Divider(),
          notif.Notification(
            name: 'fih',
            post: 'reply to fih eating seaweed',
            description: 'Reply to fih eating seaweed: can i get seaweed?',
            avatar: 'assets/images/fih.jpg',
            postImage: 'assets/images/shook.jpg',
            numOfLikes: 67,
          ),
          Divider(),
          notif.Notification(
            name: 'fih eating seaweed',
            post: 'new post',
            description: 'seatweed for free',
            avatar: 'assets/images/msfih.png',
            numOfLikes: 89,
          ),
          Divider(),
          notif.Notification(
            name: 'rich fih',
            post: 'new post',
            description: 'type me for free shrimp',
            numOfLikes: 234,
          ),
          Divider(),
          notif.Notification(
            name: 'rich fih fan boy',
            post: 'Reply to rich fih',
            description: 'Reply to rich fih: me',
            avatar: 'assets/images/fred.jpg',
            postImage: 'assets/images/fred.jpg',
            numOfLikes: 12,
          ),
          Divider(),
          notif.Notification(
            name: 'shark the hammer',
            post: 'Reply to rich fih',
            description: 'Reply to rich fih: me',
            numOfLikes: 8,
          ),
          Divider(),
          notif.Notification(
            name: 'shark',
            post: 'Reply to rich fih',
            description: 'Reply to rich fih: me',
            avatar: 'assets/images/sub.jpg',
            numOfLikes: 56,
          ),
          Divider(),
          notif.Notification(
            name: 'crab',
            post: 'Reply to rich fih',
            description: 'Reply to rich fih: me',
            numOfLikes: 3,
          ),
          Divider(),
          notif.Notification(
            name: 'fih IT support',
            post: 'Reply to rich fih',
            description: 'Reply to rich fih: me',
            avatar: 'assets/images/nemodad.jpg',
            numOfLikes: 91,
          ),
          Divider(),
          notif.Notification(
            name: 'fih farmer',
            post: 'Reply to rich fih',
            description: 'Reply to rich fih: me',
            numOfLikes: 15,
          ),
          Divider(),
        ],
      ),
    );
  }
}
