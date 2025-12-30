import 'dart:async';
import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_text.dart';

class ChapterCard1 extends StatelessWidget {
  final String title;
  final String? imagePath;
  final bool isCheck;
  final bool? isCheckFirstIndex;
  final bool? isLock;
  final bool? isCheckShow;
  final bool? isFirstLesson;
  final bool? isLastIndexCheck;
  final int lessonIndex;

  final BuildContext context;
  final VoidCallback? onTap;

  const ChapterCard1({
    super.key,
    required this.title,
    this.imagePath,
    this.onTap,
    this.isCheck = false,
    this.isLock,
    this.isLastIndexCheck = false,
    this.isCheckFirstIndex,
    required this.context,
    this.isFirstLesson,
    required this.lessonIndex,
    this.isCheckShow,
  });

  @override
  Widget build(BuildContext context) {
    // Gradient colors array

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: getHeight(0),
        horizontal: getWidth(0),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: (!isCheck && !isLock! && isFirstLesson!)
                  ? const Color(0xFFF9F9F9)
                  : (!isCheck && isLock!)
                  ? const Color(0xFFF9F9F9)
                  : AppColors.scaffoldBgColor,
              borderRadius: BorderRadius.circular(13),
            ),
            margin: EdgeInsets.only(
              bottom: isLastIndexCheck == true ? 0 : 0,

              right: getWidth(0),
            ),
            padding: EdgeInsets.only(
              top: isLastIndexCheck == true ? 15 : 15,
              bottom: getHeight(isLastIndexCheck == true ? 15 : 15),
            ),
            alignment: Alignment.center,
            child: GestureDetector(
              onTap: onTap,
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.only(
                      top: getHeight(5),
                      right: getWidth(16),
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,

                            children: [
                              CustomText(
                                textDirection: TextDirection.rtl,
                                text: title,
                                fontWeight: FontWeight.w900,
                                fontSize: getWidth(22),
                                color: AppColors.primaryTextColor,
                                textOverflow: TextOverflow.ellipsis,

                                maxLines: 2,
                              ),
                              SizedBox(height: getHeight(10)),
                            ],
                          ),
                        ),
                        SizedBox(width: getWidth(16)),

                        // Outer Animated Gradient Border
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0.0, end: 1.0),
                              duration: const Duration(milliseconds: 1500),
                              builder: (context, value, child) {
                                return Container(
                                  margin: EdgeInsets.only(
                                    bottom: getHeight(10),
                                  ),
                                  height: getWidth(72),
                                  width: getWidth(72),
                                  padding: EdgeInsets.all(getWidth(4)),
                                  decoration: isCheck
                                      ? BoxDecoration(
                                          gradient: SweepGradient(
                                            colors: animatedGradientColors,
                                            startAngle: 0.0,
                                            endAngle: 3.14 * 2 * value + 0.051,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            getWidth(24),
                                          ),
                                        )
                                      : BoxDecoration(
                                          color: AppColors.white,
                                          borderRadius: BorderRadius.circular(
                                            getWidth(24),
                                          ),
                                          border: Border.all(
                                            color: AppColors.bordarD9E0E9,
                                            width: getWidth(4),
                                          ),
                                        ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(
                                        getWidth(20),
                                      ),
                                      border: Border.all(
                                        color: isCheck
                                            ? AppColors.white
                                            : Colors.transparent,
                                        width: isCheck
                                            ? getWidth(4)
                                            : getWidth(0),
                                      ),
                                    ),
                                    child: GestureDetector(
                                      onTap: onTap,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                          getWidth(14),
                                        ),
                                        child: Image.network(
                                          (imagePath != null &&
                                                  imagePath!.isNotEmpty)
                                              ? imagePath!
                                              : 'https://www.quranspirit.com/wp-content/uploads/2021/12/Rules-of-reading-Quran-1024x1024.jpg',

                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity,
                                          loadingBuilder:
                                              (
                                                context,
                                                child,
                                                loadingProgress,
                                              ) {
                                                if (loadingProgress == null) {
                                                  return child;
                                                }
                                                return Image.asset(
                                                  IconsPath.quranD,
                                                  fit: BoxFit.cover,
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                );
                                              },
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return Image.asset(
                                                  IconsPath.quranD,
                                                  fit: BoxFit.cover,
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                );
                                              },

                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),

                            Align(
                              alignment: Alignment.center,
                              child: isLock == true
                                  ? AnimatedLockIcon()
                                  : LayoutBuilder(
                                builder: (context, constraints) {
                                  // Determine responsive icon size
                                  final iconSize = (constraints.maxWidth * 0.10)
                                      .clamp(20.0, 35.0); // was 20–40 before

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Image.asset(
                                      IconsPath.lock,
                                      fit: BoxFit.contain,
                                      height: iconSize,
                                      width: iconSize,
                                    ),
                                  );
                                },
                              ),
                            ),

                            Positioned(
                              right: getWidth(28),
                              bottom: getHeight(0),
                              child: Container(
                                height: getHeight(26),
                                width: getWidth(16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: isCheck == false
                                    ? const SizedBox()
                                    : FutureBuilder(
                                        future: Future.delayed(
                                          const Duration(milliseconds: 1700),
                                        ),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.done) {
                                            return AnimatedSwitcher(
                                              duration: const Duration(
                                                milliseconds: 800,
                                              ),
                                              transitionBuilder:
                                                  (child, animation) {
                                                    final curved =
                                                        CurvedAnimation(
                                                          parent: animation,
                                                          curve: Curves
                                                              .easeOutCubic,
                                                        );

                                                    final slide = Tween<Offset>(
                                                      begin: const Offset(
                                                        0,
                                                        -3.0,
                                                      ),
                                                      end: Offset.zero,
                                                    ).animate(curved);

                                                    final scale = Tween<double>(
                                                      begin: 0.6,
                                                      end: 1.0,
                                                    ).animate(curved);

                                                    return SlideTransition(
                                                      position: slide,
                                                      child: FadeTransition(
                                                        opacity: curved,
                                                        child: ScaleTransition(
                                                          scale: scale,
                                                          child: child,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                              child: Image.asset(
                                                IconsPath.check1,
                                                key: const ValueKey(
                                                  "checkIcon",
                                                ),
                                              ),
                                            );
                                          }
                                          return const SizedBox();
                                        },
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            right: getWidth(50),
            bottom: getHeight(0),
            child: FutureBuilder(
              future: Future.delayed(const Duration(milliseconds: 1900)),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return AnimatedOpacity(
                    duration: const Duration(milliseconds: 800),
                    opacity: 1.0,
                    child: Container(
                      height: getHeight(15),
                      width: getWidth(4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(12),
                          topLeft: Radius.circular(12),
                        ),
                        gradient: isLock! && isCheck
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFFB6F7DC),
                                  Color(0xFF8EF1C9),

                                  Color(0xFF57E7A9),
                                  Color(0xFF2DEB77),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              )
                            : null,
                        color: isLock!
                            ? AppColors.chapterBordar
                            : AppColors.chapterBordar,
                      ),
                    ),
                  );
                }
                return Container(
                  height: getHeight(15),
                  width: getWidth(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    color: AppColors.chapterBordar,
                  ),
                );
              },
            ),
          ),

          if (lessonIndex != 0)
            Positioned(
              right: getWidth(50),
              top: getHeight(0),
              child: FutureBuilder(
                future: Future.delayed(const Duration(milliseconds: 1900)),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return AnimatedOpacity(
                      duration: const Duration(milliseconds: 800),
                      opacity: 1.0,
                      child: Container(
                        height: getHeight(15),
                        width: getWidth(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                          gradient: isLock!
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF48D0E0),
                                    Color(0xFF2DA1EB),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                )
                              : null,
                          color: isCheck ? null : AppColors.chapterBordar,
                        ),
                      ),
                    );
                  }
                  return Container(
                    height: getHeight(15),
                    width: getWidth(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                      color: AppColors.chapterBordar,
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

final List<Color> animatedGradientColors = [
  Color(0xFF63F29E),
  Color(0xFF2DEB77),
  Color(0xFF2DA1EB),
  Color(0xFF2DA1EB),
  Color(0xFF2DA1EB),
  Color(0xFF2DA1EB),
  Color(0xFF3FA8EE),
  Color(0xFF3FA8EE),
  Color(0xFF3FA8EE),
  Color(0xFF3FA8EE),
  Color(0xFF51B0F0),
  Color(0xFF51B0F0),
  Color(0xFF51B0F0),
  Color(0xFF51B0F0),

  Color(0xFF63B8F2),
  Color(0xFF63B8F2),
  Color(0xFF63B8F2),
  Color(0xFF63B8F2),

  Color(0xFF75C0F4),
  Color(0xFF75C0F4),
  Color(0xFF87C8F6),
  Color(0xFF87C8F6),
  Color(0xFF87C8F6),
  Color(0xFF87C8F6),

  Color(0xFF2DEB77),
  Color(0xFF2DEB77),
  Color(0xFF2DEB77),
  Color(0xFF2DEB77),
  Color(0xFF3FEE84),
  Color(0xFF3FEE84),
  Color(0xFF3FEE84),
  Color(0xFF3FEE84),
  Color(0xFF51F091),
  Color(0xFF51F091),
  Color(0xFF51F091),
  Color(0xFF51F091),
  Color(0xFF63F29E),
  Color(0xFF63F29E),
  Color(0xFF51F091),
  Color(0xFF63F29E),
  Color(0xFF63F29E),
  Color(0xFF51F091),
  Color(0xFF63F29E),
  Color(0xFF63F29E),

  AppColors.bordarD9E0E9,
];

class AnimatedLockIcon extends StatefulWidget {
  const AnimatedLockIcon({super.key});

  @override
  AnimatedLockIconState createState() => AnimatedLockIconState();
}

class AnimatedLockIconState extends State<AnimatedLockIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    Future.delayed(const Duration(milliseconds: 1700), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final iconSize =
        (constraints.maxWidth * 0.10).clamp(20.0, 35.0);
        return ScaleTransition(
          scale: _scaleAnimation,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Image.asset(
              IconsPath.lock,
              fit: BoxFit.contain,
              height: iconSize,
              width: iconSize,
            ),
          ),
        );
      },
    );
  }
}
