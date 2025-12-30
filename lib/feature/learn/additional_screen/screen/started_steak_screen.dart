import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:najwa_brighach/feature/learn/additional_screen/controller/start_steak_controller.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/const/icons_path.dart';
import '../../../../core/global_widget/custom_submit_button.dart';
import '../../../../core/route/route.dart';

class StartedSteakScreen extends StatelessWidget {
  StartedSteakScreen({super.key});

  final controller = Get.put(StartSteakController());

  @override
  Widget build(BuildContext context) {
    controller.getNotification();

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
            alignment: Alignment.center,
            child: controller.isLoading.value
                ? SpinKitCircle(size: 65, color: AppColors.primaryColor)
                : controller.weekResponse.value!.data.week.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: getHeight(72)),

                      Align(
                        alignment: Alignment.center,
                        child: Image.asset(
                          IconsPath.fire,
                          height: getHeight(175),
                          width: getWidth(175),
                        ),
                      ),
                      SizedBox(height: getHeight(24)),

                      Obx(
                              () => Directionality(
                            textDirection: TextDirection.rtl,
                            child: Wrap(
                              spacing: 3,
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: List.generate(
                                controller.days.length,
                                    (index) => Container(
                                      margin: EdgeInsets.only(left: 30),
                                      child: Row(
                                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                                        mainAxisSize: MainAxisSize.min,
                                                                        children: [
                                      // ✅ Only this part made responsive
                                      Transform.scale(
                                        scale: (MediaQuery.of(Get.context!).size.width / 800)
                                            .clamp(0.8, 1.3),
                                        child: Checkbox(
                                          value: controller.weekResponse.value?.data.week[index].active ??
                                              false,
                                          onChanged: (value) => () {},
                                          checkColor: AppColors.white,
                                          activeColor: const Color(0xFF2DEB77),
                                          side: const BorderSide(
                                            color: Color(0xFF989898),
                                            width: 2,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                        ),
                                      ),

                                      // ✅ Text remains same
                                      CustomText(
                                        text: controller.days[index],
                                        fontSize: getWidth(22),
                                        fontWeight: FontWeight.w600,
                                        textDirection: TextDirection.rtl,
                                      ),
                                                                        ],
                                                                      ),
                                    ),
                              ),
                            ),
                          ),
                        ),




                      SizedBox(height: getHeight(48)),

                      /// لقد بدأت سلسلة من النجاحات!
                      ///
                      ///
                      controller.weekResponse.value!.data.activeCount < 2
                          ? Column(
                              children: [
                                CustomText(
                                  text: " !ما شاء الله 🌟 بداية مُوَفَّقَة",
                                  fontWeight: FontWeight.w700,
                                  fontSize: getWidth(28),
                                  color: AppColors.primaryTextColor,
                                ),
                                SizedBox(height: getHeight(8)),

                                CustomText(
                                  textAlign: TextAlign.center,
                                  text:
                                      "كل خطوة صغيرة في رحلة طلب العلم هي إنجاز بحد ذاته.",
                                  fontWeight: FontWeight.w600,
                                  fontSize: getWidth(24),
                                  color: AppColors.textColor565f,
                                  textDirection: TextDirection.rtl,
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  textDirection: TextDirection.rtl,
                                  children: [
                                    CustomText(
                                      text: "مواظَبة لمدة",
                                      fontWeight: FontWeight.w700,
                                      fontSize: getWidth(28),
                                      color: AppColors.primaryTextColor,
                                      textDirection: TextDirection.rtl,
                                    ),
                                    CustomText(
                                      text:
                                          " ${controller.weekResponse.value?.data.activeCount} ",
                                      fontWeight: FontWeight.w700,
                                      fontSize: getWidth(28),
                                      color: AppColors.primaryTextColor,
                                      textDirection: TextDirection.rtl,
                                    ),
                                    CustomText(
                                      text: "أيام!",
                                      fontWeight: FontWeight.w700,
                                      fontSize: getWidth(28),
                                      color: AppColors.primaryTextColor,
                                      textDirection: TextDirection.rtl,
                                    ),
                                  ],
                                ),
                                SizedBox(height: getHeight(8)),

                                CustomText(
                                  textAlign: TextAlign.center,
                                  text:
                                      "كل يوم يُقربك من الإتقان، فاحرص رعاك الله على المُوَاصَلة غَدًا!",
                                  fontWeight: FontWeight.w600,
                                  fontSize: getWidth(20),
                                  color: AppColors.textColor565f,
                                  textDirection: TextDirection.rtl,
                                ),
                              ],
                            ),

                      Spacer(),
                      CustomSubmitButton(
                        text: "تابع",
                        onTap: () {
                          Get.offAllNamed(AppRoutes.navBarScreen);
                        },
                      ),
                      SizedBox(height: getHeight(24)),
                    ],
                  )
                : Center(child: CustomText(text: "لم يتم العثور على البيانات")),
          );
        }),
      ),
    );
  }
}
