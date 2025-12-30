import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_sizes.dart';
import '../../../core/global_widget/custom_text.dart';

class ChapterCard2 extends StatelessWidget {
  final String title;
  final String? imagePath;
  final bool isCheck;
  final bool isFinalCheck;
  final bool isGreen;
  final bool isLock;
  final int length;
  final bool chapterLength;
  final BuildContext context;

  final VoidCallback? onTap;

  const ChapterCard2({
    super.key,
    required this.title,
    this.imagePath,
    this.onTap,
    this.isCheck = false,
    this.isLock = true,

    required this.isGreen,
    required this.context,
    required this.length,
    required this.chapterLength,
    required this.isFinalCheck,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: getHeight(0),
        horizontal: getWidth(0),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: EdgeInsets.only(top: 0, right: getWidth(0)),
            padding: EdgeInsets.only(top: 20, bottom: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: isCheck
                  ? const Color(0xFFf9f6fe)
                  : const Color(0xFFfbfafe),
            ),
            alignment: Alignment.center,
            child: GestureDetector(
              onTap: onTap,
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.only(right: getWidth(16)),
                    margin: EdgeInsets.only(bottom: 8, top: 5),
                    decoration: BoxDecoration(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              CustomText(
                                text: "مَحَطَّة التَّقييم",
                                fontWeight: FontWeight.w900,
                                fontSize: getWidth(24),
                                color: AppColors.primaryTextColor,
                              ),
                              CustomText(
                                text:
                                    "اخْتَبِر مهاراتك للانتقال إلى الفصل التالي.",
                                fontWeight: FontWeight.w700,
                                fontSize: getWidth(18),
                                color: AppColors.primaryTextColor,
                                textOverflow: TextOverflow.clip,
                                textDirection: TextDirection.rtl,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: getWidth(16)),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              height: getWidth(72),
                              width: getWidth(72),
                              decoration: BoxDecoration(
                                color: isCheck
                                    ? const Color(0xFFDBCEF9)
                                    : const Color(0xFFE9E2FB),
                                borderRadius: BorderRadius.circular(
                                  getWidth(24),
                                ),
                                border: Border.all(
                                  color: isCheck
                                      ? AppColors.primaryPurple
                                      : const Color(0xffB69BF2),
                                  width: getWidth(4),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(
                                  getWidth(4),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    getWidth(14),
                                  ),
                                  child: Image.network(
                                    imagePath ??
                                        'https://www.quranspirit.com/wp-content/uploads/2021/12/Rules-of-reading-Quran-1024x1024.jpg',
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            return child;
                                          }
                                          return Image.asset(
                                            IconsPath.checkpoint1,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        IconsPath.medium,
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),

                            Positioned(
                              child: isLock == true
                                  ? const AnimatedLockIcon()
                                  : LayoutBuilder(
                                builder: (context, constraints) {
                                  final iconSize =
                                  (constraints.maxWidth * 0.10).clamp(20.0, 35.0);

                                  return Image.asset(
                                    IconsPath.lock,
                                    fit: BoxFit.contain,
                                    height: iconSize,
                                    width: iconSize,
                                  );
                                },
                              ),
                            ),

                          ],
                        ),
                      ],
                    ),
                  ),




                  Positioned(
                    right: getWidth(45),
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
            ),
          ),

          if (length > 1)
            Positioned(
              right: getWidth(50),
              top: getHeight(0),
              child: FutureBuilder(
                future: Future.delayed(const Duration(milliseconds: 1900)),
                builder: (context, snapshot) {
                  bool showGradient =
                      snapshot.connectionState == ConnectionState.done;
                  return Container(
                    height: getHeight(15),
                    width: getWidth(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                      gradient: showGradient && isGreen
                          ? const LinearGradient(
                              colors: [
                                Color(0xFF2DEB77),

                                Color(0xFF2DA1EB),
                                Color(0xFF2DA1EB),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            )
                          : LinearGradient(
                              colors: [
                                AppColors.chapterBordar,
                                AppColors.chapterBordar,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                    ),
                  );
                },
              ),
            ),
          if (chapterLength)
            Positioned(
              right: getWidth(52),
              bottom: getHeight(0),
              child: FutureBuilder(
                future: Future.delayed(const Duration(milliseconds: 1900)),
                builder: (context, snapshot) {
                  bool showGradient =
                      snapshot.connectionState == ConnectionState.done;
                  return Container(
                    height: getHeight(15),
                    width: getWidth(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        topLeft: Radius.circular(12),
                      ),
                      gradient: isFinalCheck
                          ? const LinearGradient(
                              colors: [
                                Color(0xFF2DEB77),
                                Color(0xFF2DEB77),
                                Color(0xFF2DEB77),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            )
                          : LinearGradient(
                              colors: [
                                AppColors.chapterBordar,
                                AppColors.chapterBordar,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                    ),
                  );
                },
              ),
            ),

          // Lock overlay
          if (!isLock)
            Container(
              margin: EdgeInsets.only(top: getHeight(5)),
              height: getWidth(90),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0x73F2F7FD),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
        ],
      ),
    );
  }
}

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
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    Future.delayed(const Duration(milliseconds: 1500), () {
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
          child: Image.asset(
            IconsPath.lock,
            fit: BoxFit.contain,
            height: iconSize,
            width: iconSize,
          ),
        );
      },
    );
  }
}

///
