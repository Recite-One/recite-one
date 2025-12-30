import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:najwa_brighach/core/const/app_colors.dart';
import 'package:najwa_brighach/core/const/app_sizes.dart';
import 'package:najwa_brighach/core/global_widget/custom_appbar.dart';
import 'package:najwa_brighach/core/global_widget/custom_text.dart';
import 'package:url_launcher/url_launcher.dart';

class TermOfServiceScreen extends StatelessWidget {
  const TermOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          fontWeight: FontWeight.w700,
          size: 22,
          title: "شروط الاستخدام",
          centerTitle: true,
          leading: Icon(Icons.arrow_back_ios, size: getHeight(28)),
        ),
      
        body: Container(
          alignment: Alignment.topRight,
          margin: EdgeInsets.symmetric(horizontal: getWidth(20)),
      
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: getHeight(42)),
      
                CustomText(
                  text:
                      'مرحباً بك في منصة "Recite One". باستخدامك للتطبيق فإنك توافق على هذه الشروط، يرجى قراءتها بعناية.',
                  fontWeight: FontWeight.w400,
                  textDirection: TextDirection.rtl,
      
                  fontSize: getWidth(22),
                  color: AppColors.textColorF85,
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "الاستخدام المسموح",
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(22),
                        color: AppColors.textColor2D2D,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomText(
                      text: "1. ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
      
                SizedBox(height: getHeight(10)),
      
                buildDotSeparatedText(
                  "يمكنك استخدام منصة \"Recite One\" للتعلّم الشخصي فقط.",
                ),
      
                buildDotSeparatedText(
                  "لا يجوز استخدام التطبيق لأي غرض غير قانوني أو ضار.",
                ),
                buildDotSeparatedText(
                  "لا يجوز نسخ أو إعادة توزيع المحتوى من دون إذن كتابي مسبق.",
                ),
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "الحساب",
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(22),
                        color: AppColors.textColor2D2D,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomText(
                      text: "2. ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
      
                SizedBox(height: getHeight(10)),
      
                buildDotSeparatedText(
                  'أنت مسؤول عن الحفاظ على سرية بيانات تسجيل الدخول الخاصة بك.',
                ),
      
                buildDotSeparatedText(
                  "يجب أن تقدم معلومات صحيحة عند إنشاء حسابك.",
                ),
                buildDotSeparatedText(
                  "يمكنك حذف حسابك في أي وقت من خلال الإعدادات.",
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "المحتوى",
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(22),
                        color: AppColors.textColor2D2D,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomText(
                      text: "3. ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
                SizedBox(height: getHeight(10)),
      
                buildDotSeparatedText(
                  'جميع المواد التعليمية والوسائط داخل منصة "Recite One" مملوكة أو مرخّصة للتطبيق.',
                ),
      
                buildDotSeparatedText(
                  "يمكنك استخدام هذه المواد للتعلّم فقط، وليس لإعادة النشر أو الاستخدام التجاري.",
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "التغييرات والتحديثات",
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(22),
                        color: AppColors.textColor2D2D,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomText(
                      text: "4. ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
                SizedBox(height: getHeight(10)),
      
                buildDotSeparatedText(
                  'قد نقوم بتحديث التطبيق أو إضافة ميزات جديدة من وقت لآخر.',
                ),
      
                buildDotSeparatedText(
                  "قد نقوم أيضاً بتعديل هذه الشروط، وسيتم نشر التغييرات داخل التطبيق. استمرارك في الاستخدام يعني موافقتك على الشروط المحدّثة.",
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "المسؤولية",
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(22),
                        color: AppColors.textColor2D2D,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomText(
                      text: "5. ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
                SizedBox(height: getHeight(10)),
      
                buildDotSeparatedText(
                  "نبذل قصارى جهدنا للحفاظ على عمل التطبيق بشكل آمن وسلس، ولكننا لا نضمن خلوه من الأعطال أو الأخطاء دائماً.",
                ),
                buildDotSeparatedText(
                  "منصة \"Recite One\" غير مسؤولة عن أي خسائر مباشرة أو غير مباشرة تنتج عن استخدام التطبيق.",
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "إنهاء الاستخدام",
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(22),
                        color: AppColors.textColor2D2D,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomText(
                      text: "6. ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
                SizedBox(height: getHeight(10)),
      
                CustomText(
                  text:
                      "نحتفظ بالحق في تعليق أو إنهاء استعمالك للتطبيق إذا قمت بانتهاك هذه الشروط.",
                  textDirection: TextDirection.rtl,
                  fontWeight: FontWeight.w400,
                  fontSize: getWidth(22),
                  color: AppColors.text6875,
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "التواصل",
                        fontWeight: FontWeight.w700,
                        fontSize: getWidth(22),
                        color: AppColors.textColor2D2D,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    CustomText(
                      text: "7. ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
                SizedBox(height: getHeight(10)),
                RichText(
                  textDirection: TextDirection.rtl,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: getWidth(22),
                      fontWeight: FontWeight.w400,
                      color: AppColors.text6875,
                    ),
                    children: [
                      TextSpan(
                        text: "إذا كانت لديك أسئلة أو ملاحظات، يمكنك التواصل معنا عبر البريد الإلكتروني:\n",
                      ),
                      TextSpan(
                        text: "contact@reciteone.com",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            const String email = 'contact@reciteone.com';
                            const String subject = 'Hello';
                            const String body = 'Your message here';
      
                            // Encode subject and body
                            final String encodedSubject = Uri.encodeComponent(subject);
                            final String encodedBody = Uri.encodeComponent(body);
      
                            // Option 1: Gmail app specific URI
                            final Uri gmailAppUri = Uri(
                              scheme: 'com.google.android.gm',
                              host: 'compose',
                              queryParameters: {
                                'to': email,
                                'subject': encodedSubject,
                                'body': encodedBody,
                              },
                            );
      
                            // Option 2: Gmail web (will open in Chrome/browser)
                            final Uri gmailWebUri = Uri.parse(
                              'https://mail.google.com/mail/?view=cm&fs=1&tf=1&to=$email&su=$encodedSubject&body=$encodedBody',
                            );
      
                            try {
                              // Try Gmail app first
                              if (await canLaunchUrl(gmailAppUri)) {
                                await launchUrl(gmailAppUri);
                                debugPrint("✅ Gmail app launched");
                              }
                              // If Gmail app not available, open Gmail web in Chrome
                              else {
                                await launchUrl(
                                  gmailWebUri,
                                  mode: LaunchMode.externalApplication,
                                );
                                debugPrint("✅ Gmail web launched in browser");
                              }
                            } catch (e) {
                              debugPrint("❌ Error launching email: $e");
                            }
                          },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: getHeight(10)),
      
                CustomText(
                  text: "آخر تحديث 🗓️ أكتوبر 2025",
                  fontWeight: FontWeight.w700,
                  fontSize: getWidth(20),
                  color: AppColors.textColor2D2D,
                  textDirection: TextDirection.rtl,
                ),
      
                SizedBox(height: getHeight(100)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildDotSeparatedText(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: CustomText(
            text: text,
            textDirection: TextDirection.rtl,
            fontWeight: FontWeight.w400,
            fontSize: getWidth(22),
            color: AppColors.text6875,
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          height: getWidth(8),
          width: getWidth(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Color(0xFF636f85),
          ),
        ),
      ],
    );
  }
}
