// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glitch_video_editor/components/app_text.dart';
import 'package:glitch_video_editor/components/apply_button.dart';
import 'package:glitch_video_editor/utils/colors.dart';

class StickersScreen extends StatefulWidget {
  const StickersScreen({super.key});

  @override
  State<StickersScreen> createState() => _StickersScreenState();
}

class _StickersScreenState extends State<StickersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> selectedStickers = [];

  // Emoji Tab Stickers
  final List<String> emojiStickers = [
    '😀',
    '😎',
    '😂',
    '😉',
    '🥰',
    '😊',
    '😁',
    '☺️',
    '😇',
    '🤓',
    '😆',
    '😃',
    '🤔',
    '😈',
    '👻',
    '💀',
    '👍',
    '👎',
    '👏',
    '🙌',
    '🤝',
    '✌️',
    '👆',
    '🤘',
    '💪',
    '🦾',
    '🙏',
    '✨',
    '⭐',
    '🌟',
    '💫',
    '🔥',
  ];

  // Shapes Tab Stickers
  final List<String> shapesStickers = ['⭕', '⬜', '🔺', '⭐', '🟣', '⬜', '🔺', '⭐'];

  // Neon Tab Stickers (using shapes and symbols)
  final List<String> neonStickers = ['⭕', '⬜', '', '⭐', '🟣', '⬜', '❤️', '⚡'];

  // Memes Tab Stickers
  final List<String> memesStickers = [
    '🤪',
    '💀',
    '😂',
    '🔥',
    '💩',
    '💯',
    '👀',
    '🤡',
    '🤢',
    '🤧',
    '💪',
    '🧟',
    '💀',
    '👽',
    '🤖',
    '👾',
    '😬',
    '💀',
    '😂',
    '😃',
    '🤓',
    '😎',
    '😆',
    '😃',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleSticker(String sticker) {
    setState(() {
      if (selectedStickers.contains(sticker)) {
        selectedStickers.remove(sticker);
      } else {
        selectedStickers.add(sticker);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4A3268),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kPrimaryDark, const Color(0xFF4A3268)],
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 40.w,
                            height: 40.h,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3D2B5E),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18.sp),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        AppText(text: 'Stickers 😍', fontSize: 20, fontWeight: FontWeight.w600),
                        const Spacer(),
                        // Apply Button
                        ApplyButton(
                          onTap: () {
                            // Handle apply action
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Image Preview Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Container(
                width: double.infinity,
                height: 180.h,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r), color: Colors.black),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1514565131-fce0801e5785?w=800',
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Display selected stickers on image
                    ...selectedStickers.asMap().entries.map((entry) {
                      int idx = entry.key;
                      String sticker = entry.value;
                      return Positioned(
                        left: 20.w + (idx * 30.w),
                        top: 20.h + (idx * 20.h),
                        child: Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(sticker, style: TextStyle(fontSize: 32.sp)),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // Tab Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.1), width: 1)),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicatorColor: kPrimaryLight,
                  indicatorWeight: 3,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white.withOpacity(0.6),
                  labelStyle: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
                  unselectedLabelStyle: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w400, fontFamily: 'Poppins'),
                  tabs: const [
                    Tab(text: 'Emoji'),
                    Tab(text: 'Shapes'),
                    Tab(text: 'Neon'),
                    Tab(text: 'Memes'),
                  ],
                ),
              ),
            ),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Emoji Tab
                  _buildStickerGrid(emojiStickers),

                  // Shapes Tab
                  _buildStickerGrid(shapesStickers),

                  // Neon Tab
                  _buildStickerGrid(neonStickers),

                  // Memes Tab
                  _buildStickerGrid(memesStickers),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStickerGrid(List<String> stickers) {
    return GridView.builder(
      padding: EdgeInsets.all(16.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 1,
      ),
      itemCount: stickers.length,
      itemBuilder: (context, index) {
        final sticker = stickers[index];
        final isSelected = selectedStickers.contains(sticker);

        return GestureDetector(
          onTap: () => _toggleSticker(sticker),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF5E3A8F),
              borderRadius: BorderRadius.circular(12.r),
              border: isSelected ? Border.all(color: kPrimaryLight, width: 3) : null,
            ),
            child: Center(
              child: sticker.isEmpty ? Container() : Text(sticker, style: TextStyle(fontSize: 32.sp)),
            ),
          ),
        );
      },
    );
  }
}
