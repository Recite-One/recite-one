import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/const/icons_path.dart';
import 'package:najwa_brighach/core/global_widget/custom_submit_button.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/feature/share_app/controller/share_app_controller.dart';
import 'package:share_plus/share_plus.dart';


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart'; // নিশ্চিত করুন এই প্যাকেজটি ইমপোর্ট করা আছে

class ShareAppScreen extends StatelessWidget {
  ShareAppScreen({super.key});

  final controller = Get.put(ShareAppController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.shareAppBg,
        child: Column(
          children: [
            /// Top Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: getHeight(98),
                left: getWidth(16),
                right: getWidth(16),
                bottom: getHeight(24),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    IconsPath.addGroup,
                    height: getHeight(102, maxHeight: 105),
                    width: getWidth(99, maxWidth: 103),
                  ),
                  SizedBox(height: getHeight(24, maxHeight: 28)),
                  CustomText(
                    textAlign: TextAlign.center,
                    text: ".ادعُ أصدقاءك، وشاركهم أجر هذا العلم ",
                    fontSize: getWidth(24, maxWidth: 26),
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryTextColor,
                  ),
                  SizedBox(height: getHeight(8, maxHeight: 10)),
                  CustomText(
                    textAlign: TextAlign.center,
                    text: " .عن كل صديق تدعوه، تنال بإذن الله أجر كل حرفٍ يتعلّمه",
                    fontSize: getWidth(18, maxWidth: 18),
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryTextColor,
                  ),
                  SizedBox(height: getHeight(24, maxHeight: 26)),
                ],
              ),
            ),

            /// Bottom Section
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.scaffoldBgColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomText(
                          text: "شارك الرابط",
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryTextColor,
                        ),
                        SizedBox(width: getWidth(5)),
                        Image.asset(
                          IconsPath.link,
                          height: getHeight(20),
                          width: getWidth(20),
                        ),
                      ],
                    ),
                    SizedBox(height: getHeight(8)),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F6FC),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFDBE2EA)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Obx(() => Text(
                              controller.link.value,
                              textDirection: TextDirection.ltr, // লিংকের জন্য LTR ভালো
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                            )),
                          ),
                          GestureDetector(
                            onTap: () async {
                              await Clipboard.setData(
                                ClipboardData(text: controller.link.value),
                              );

                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'تم نسخ الرابط',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: getWidth(18)),
                                      textAlign: TextAlign.center,
                                    ),
                                    backgroundColor: Colors.white,
                                    duration: const Duration(milliseconds: 1500),
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 12,
                                    ),
                                    elevation: 6,
                                  ),
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Image.asset(
                                IconsPath.copy,
                                height: getHeight(20),
                                width: getWidth(20),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: getHeight(20)),

                    CustomSubmitButton(
                      text: "ادعُ أصدقاءك",
                      onTap: () {
                        // শেয়ার করার টেক্সট
                        final String shareText = "أنصحك بتجربة هذا التطبيق! أستخدمه لتعلّم التجويد وأظنّ أنّك ستجده مفيدًا\n\n"
                            "${controller.link.value}";

                        // iPad এর জন্য পজিশন সেট করা
                        final box = context.findRenderObject() as RenderBox?;

                        Share.share(
                          shareText,
                          sharePositionOrigin: box != null
                              ? box.localToGlobal(Offset.zero) & box.size
                              : null,
                        );
                      },
                      border: AppColors.primaryColor,
                    ),                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

  //
  // SharePlus.instance.share(
  // ShareParams(text: 'https://apps.apple.com/us/app/recite-one/id6756200836')
  // );
  //

  // void showShareBottomSheet(BuildContext context) {
  //   showModalBottomSheet(
  //     backgroundColor: AppColors.white,
  //     context: context,
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
  //     ),
  //     builder: (context) {
  //       return Padding(
  //         padding: const EdgeInsets.all(24),
  //
  //         child: SizedBox(
  //           width: double.infinity,
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.end,
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               CustomText(
  //                 text: "شارك الأصدقاء",
  //                 fontSize: 16,
  //                 fontWeight: FontWeight.w600,
  //                 color: AppColors.primaryTextColor,
  //               ),
  //
  //               SizedBox(height: getHeight(16)),
  //
  //               Wrap(
  //                 children: [
  //                   Column(
  //                     crossAxisAlignment: CrossAxisAlignment.center,
  //                     mainAxisAlignment: MainAxisAlignment.spaceAround,
  //                     children: [
  //                       Image.asset(
  //                         IconsPath.messenger,
  //                         height: getHeight(36),
  //                         width: getWidth(36),
  //                       ),
  //                       SizedBox(height: getHeight(4)),
  //
  //                       CustomText(
  //                         text: "رسول",
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w500,
  //                         color: Color(0xFF3A3A3A),
  //                       ),
  //                     ],
  //                   ),
  //                   SizedBox(width: getWidth(35)),
  //
  //                   Column(
  //                     crossAxisAlignment: CrossAxisAlignment.center,
  //                     mainAxisAlignment: MainAxisAlignment.start,
  //                     children: [
  //                       Image.asset(
  //                         IconsPath.whatsapp,
  //                         height: getHeight(36),
  //                         width: getWidth(36),
  //                       ),
  //                       SizedBox(height: getHeight(4)),
  //
  //                       CustomText(
  //                         text: "واتساب",
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w400,
  //                         color: Color(0xFF3A3A3A),
  //                       ),
  //                     ],
  //                   ),
  //                   SizedBox(width: getWidth(35)),
  //
  //                   Column(
  //                     crossAxisAlignment: CrossAxisAlignment.center,
  //                     mainAxisAlignment: MainAxisAlignment.start,
  //                     children: [
  //                       Image.asset(
  //                         IconsPath.facebook,
  //                         height: getHeight(36),
  //                         width: getWidth(36),
  //                       ),
  //                       SizedBox(height: getHeight(4)),
  //
  //                       CustomText(
  //                         text: "موجز الأخبار",
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w500,
  //                         color: Color(0xFF3A3A3A),
  //                       ),
  //                     ],
  //                   ),
  //                   SizedBox(width: getWidth(35)),
  //
  //                   Column(
  //                     crossAxisAlignment: CrossAxisAlignment.center,
  //                     mainAxisAlignment: MainAxisAlignment.start,
  //                     children: [
  //                       Image.asset(
  //                         IconsPath.telegram,
  //                         height: getHeight(36),
  //                         width: getWidth(36),
  //                       ),
  //                       SizedBox(height: getHeight(4)),
  //
  //                       CustomText(
  //                         text: "برقية",
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w500,
  //                         color: Color(0xFF3A3A3A),
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               ),
  //               SizedBox(height: getHeight(20)),
  //
  //
  //               GestureDetector(
  //                 onTap: (){
  //
  //                   Clipboard.setData(
  //                     ClipboardData(text: 'https://yourapp.link'),
  //                   );
  //
  //
  //
  //                 },
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.end,
  //                   crossAxisAlignment: CrossAxisAlignment.center,
  //                   children: [
  //                     CustomText(
  //                       text: "Copy link",
  //                       fontSize: 14,
  //                       fontWeight: FontWeight.w400,
  //                       color: Color(0xFF3A3A3A),
  //                     ),
  //                     SizedBox(width: getWidth(8)),
  //                     Image.asset(
  //                       IconsPath.copyIcon,
  //                       height: getHeight(40),
  //                       width: getWidth(40),
  //                     ),
  //
  //
  //
  //                   ],
  //                 ),
  //               ),
  //
  //               SizedBox(height: getHeight(80)),
  //
  //
  //
  //
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }


