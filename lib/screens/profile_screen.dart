import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_button.dart';
import '../widgets/newsfeed_card.dart';
import '../widgets/custom_dialogs.dart'; // Ensure this is imported

class ProfileScreen extends StatefulWidget {
  final String? username;

  const ProfileScreen({super.key, this.username});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // --- PHOTOS LIST ---
  final List<String> photos = [
    'https://images.unsplash.com/photo-1560275619-4662e36fa65c?w=600', // Cute Shark
    'https://images.unsplash.com/photo-1522069169874-c58ec4b76be5?w=600', // Clownfish
    'https://images.unsplash.com/photo-1535591273668-578e31182c4f?w=600', // Blue Tang
    'https://images.unsplash.com/photo-1544551763-77ef2d0cfc6c?w=600', // Reef
    'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=600', // Fish
    'https://images.unsplash.com/photo-1583212292454-1fe6229603b7?w=600', // Sea life
  ];

  final String coverImageUrl =
      'https://images.unsplash.com/photo-1544551763-77ef2d0cfc6c?w=1200';
  final String profileImageUrl =
      'https://images.unsplash.com/photo-1560275619-4662e36fa65c?w=600';

  // --- HELPER WIDGET FOR GRID IMAGES (Like your friend's code) ---
  Widget buildGridImage(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: Colors.grey[300],
          child: const Center(
            child: CircularProgressIndicator(color: FB_DARK_PRIMARY),
          ),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayName = widget.username ?? 'helo';

    return DefaultTabController(
      length: 3,
      child: Container(
        color: const Color.fromARGB(255, 217, 192, 192),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- HEADER SECTION ---
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 217, 192, 192),
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(coverImageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey[300],
                          backgroundImage: CachedNetworkImageProvider(
                            profileImageUrl,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),

              // --- USER INFO ---
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: displayName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomFont(
                          text: '777',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomFont(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomFont(
                          text: '67',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomFont(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // --- TABS ---
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomFont(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(
                  children: [
                    // --- 1. POSTS TAB ---
                    ListView(
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        NewsFeedCard(
                          userName: displayName,
                          postContent: 'Just caught this fish!',
                          numOfLikes: 250,
                          hasImage: true,
                          image:
                              'https://images.unsplash.com/photo-1522069169874-c58ec4b76be5?w=600',
                          avatar: profileImageUrl,
                          date: 'December 17, 2025',
                        ),
                      ],
                    ),

                    // --- 2. ABOUT TAB ---
                    ListView(
                      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
                      children: [
                        Card(
                          child: Padding(
                            padding: EdgeInsets.all(ScreenUtil().setSp(15)),
                            child: CustomFont(
                              text: 'Bio: I like fish 親',
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // --- 3. PHOTOS TAB (Using GridView.count as requested) ---
                    // This matches your friend's structure!
                    GridView.count(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      padding: EdgeInsets.all(ScreenUtil().setSp(10)),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: List.generate(photos.length, (index) {
                        return GestureDetector(
                          onTap: () => customShowImageDialog(
                            context,
                            imageUrl: photos[index],
                            // Note: We don't need 'isAsset: true' because
                            // your custom_dialogs.dart automatically detects it!
                          ),
                          child: buildGridImage(photos[index]),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
