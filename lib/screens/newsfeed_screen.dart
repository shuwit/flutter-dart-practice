import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Import your widgets
import '../widgets/newsfeed_card.dart'; // Friend's card
import '../widgets/post_card.dart'; // Your card (used for ads)

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          // --- 1. POST ---
          const NewsFeedCard(
            userName: 'fih',
            postContent: 'Bloob bloob bloob',
            numOfLikes: 200,
            numOfComments: 20,
            hasImage: true,
            avatar: 'assets/images/fih.jpg',
            commentAvatar: 'assets/images/me.jpg',
            date: 'August 23, 2025',
          ),

          // --- 1. AD CAROUSEL (FISHING ADS) ---
          _buildAdCarousel(),

          // --- 2. POST ---
          const NewsFeedCard(
            userName: 'miss fih',
            postContent: 'Bloob bloob bloob bloob bloob bloob ',
            numOfLikes: 10,
            numOfComments: 5,
            numOfShares: 50,
            hasImage: true,
            image: 'assets/images/shook.jpg',
            avatar: 'assets/images/msfih.png',
            commentAvatar: 'assets/images/me.jpg',
            date: 'December 7, 2025',
          ),

          // --- 2. AD CAROUSEL ---
          _buildAdCarousel(),

          // --- 3. POST ---
          const NewsFeedCard(
            userName: 'fred the fih',
            postContent: 'just mopping the floor',
            numOfLikes: 1100,
            numOfComments: 29,
            numOfShares: 50,
            hasImage: true,
            image: 'assets/images/fred.jpg',
            avatar: 'assets/images/fredpfp.jpg',
            commentAvatar: 'assets/images/me.jpg',
            date: 'March 28, 2025',
          ),

          // --- 3. AD CAROUSEL ---
          _buildAdCarousel(),

          // --- 4. POST ---
          const NewsFeedCard(
            userName: 'submarine',
            postContent: 'pingg pingg pingg',
            numOfLikes: 200,
            numOfComments: 20,
            hasImage: true,
            avatar: 'assets/images/sub.jpg',
            commentAvatar: 'assets/images/me.jpg',
            date: 'Febuary 14, 2025',
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  // --- AD CAROUSEL BUILDER ---
  Widget _buildAdCarousel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // TITLE: Advertisement/ Promotion
        Padding(
          padding: EdgeInsets.only(left: 10.w, top: 10.h, bottom: 5.h),
          child: Text(
            'Advertisement/ Promotion',
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ),
        // CAROUSEL
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 550.h,
            padEnds: false,
            viewportFraction: 0.9,
          ),
          items: carouselItems(),
        ),
      ],
    );
  }

  // --- FISHING & CATCHING UPDATES ---
  List<Widget> carouselItems() {
    return [
      // 1. Big Game Fishing
      PostCard(
        userName: 'Deep Sea Charters',
        imageUrl:
            'https://images.unsplash.com/photo-1544551763-77ef2d0cfc6c?w=600',
        profileImageUrl:
            'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=100',
        postContent:
            'Monster catch of the day! 🐟 Captain Mike just hauled in this 500lb Marlin off the coast. Book your trip now!',
        date: 'Sponsored',
        isAds: true,
        adsMarket: 'Charter Boats',
      ),
      // 2. Fishing Gear Sale
      PostCard(
        userName: 'Pro Angler Shop',
        imageUrl:
            'https://images.unsplash.com/photo-1520256862855-398228c41684?w=600',
        profileImageUrl:
            'https://images.unsplash.com/photo-1511367461989-f85a21fda167?w=100',
        postContent:
            'New Shimano reels just dropped! 🎣 Get the precision you need for your next tournament. 20% off this weekend.',
        date: 'Sponsored',
        isAds: true,
        adsMarket: 'Fishing Gear',
      ),
      // 3. Aquarium Updates
      PostCard(
        userName: 'Exotic Aquatics',
        imageUrl:
            'https://images.unsplash.com/photo-1522069169874-c58ec4b76be5?w=600',
        profileImageUrl:
            'https://images.unsplash.com/photo-1535591273668-578e31182c4f?w=100',
        postContent:
            'Rare Clownfish shipment arrived! 🐠 Perfect for your saltwater setup. Come visit us to see these colors in person.',
        date: 'Sponsored',
        isAds: true,
        adsMarket: 'Pet Fish',
      ),
      // 4. Fly Fishing Tips
      PostCard(
        userName: 'River Guide Monthly',
        imageUrl:
            'https://images.unsplash.com/photo-1498654896293-37aacf113fd9?w=600',
        profileImageUrl:
            'https://images.unsplash.com/photo-1464802686167-b939a6910659?w=100',
        postContent:
            'Master the "Roll Cast" today. 🌊 Our latest guide helps you catch elusive trout in tight streams.',
        date: 'Sponsored',
        isAds: true,
        adsMarket: 'Fly Fishing',
      ),
      // 5. Bass Tournament News
      PostCard(
        userName: 'Bassmaster Updates',
        imageUrl:
            'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=600',
        profileImageUrl:
            'https://images.unsplash.com/photo-1511367461989-f85a21fda167?w=100',
        postContent:
            'Who will take the trophy this year? 🏆 Follow live updates from the Lake Fork Championship.',
        date: 'Sponsored',
        isAds: true,
        adsMarket: 'Tournaments',
      ),
      // 6. Sustainable Fishing
      PostCard(
        userName: 'Ocean Guardians',
        imageUrl:
            'https://images.unsplash.com/photo-1583212292454-1fe6229603b7?w=600',
        profileImageUrl:
            'https://images.unsplash.com/photo-1464802686167-b939a6910659?w=100',
        postContent:
            'Help us protect the reefs. 🪸 Learn about catch-and-release practices that save our oceans for future generations.',
        date: 'Sponsored',
        isAds: true,
        adsMarket: 'Conservation',
      ),
      // 7. Fresh Market
      PostCard(
        userName: 'Local Catch Market',
        imageUrl:
            'https://images.unsplash.com/photo-1534604973900-c43ab4c2e0ab?w=600',
        profileImageUrl:
            'https://images.unsplash.com/photo-1511367461989-f85a21fda167?w=100',
        postContent:
            'Fresh Salmon and Tuna just landed! 🍣 Sushi grade quality, available at the downtown pier market.',
        date: 'Sponsored',
        isAds: true,
        adsMarket: 'Seafood',
      ),
    ];
  }
}
