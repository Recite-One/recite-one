import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/global_widget/custom_appbar.dart';
import '../../../../core/global_widget/custom_text.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          ///  سياسة الخصوصية
          title: "سياسة الخصوصية",
          centerTitle: true,
          fontWeight: FontWeight.w700,
          size: 26,
          leading: Icon(Icons.arrow_back_ios),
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
                  text: "سياسة الخصوصية",
                  fontWeight: FontWeight.w800,
                  fontSize: getWidth(24),
                  color: AppColors.textColor2D2D,
                ),
      
                SizedBox(height: getHeight(10)),
                CustomText(
                  text:
                      'في منصة "Recite One" خصوصيتك مهمة لنا. توضح هذه السياسة نوع المعلومات التي نجمعها وكيف نستخدمها.',
                  fontWeight: FontWeight.w400,
                  fontSize: getWidth(22),
                  color: AppColors.textColorF85,
                  textDirection: TextDirection.rtl,
                ),
                SizedBox(height: getHeight(21)),
      
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomText(
                      text: " المعلومات التي نجمعها  ",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                    CustomText(
                      text: "1.",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
      
                SizedBox(height: getHeight(10)),
      
                buildDotSeparatedText(
                  "معلومات الحساب: الاسم، البريد الإلكتروني، وكلمة المرور (في حال التسجيل).",
                ),
                buildDotSeparatedText(
                  "معلومات التعلّم: الدروس، الاختبارات، سلسلة الإنجازات، والمكافآت.",
                ),
                buildDotSeparatedText(
                  "معلومات الجهاز: اللغة، نوع الجهاز، والاستخدام الأساسي للتطبيق.",
                ),
                Container(
                  margin: EdgeInsets.only(right: 30),
                  child: CustomText(
                    text: "نحن لا نجمع تفاصيل شخصية غير ضرورية.",
                    fontWeight: FontWeight.w400,
                    fontSize: getWidth(22),
                    color: AppColors.text6875,
                    textDirection: TextDirection.rtl,
                  ),
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomText(
                      text: "كيف نستخدم بياناتك",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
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
                buildDotSeparatedText('لتوفير وتحسين تجربة منصة \n"Recite One".'),
                buildDotSeparatedText("لحفظ تقدمك وتخصيص تجربتك التعليمية."),
                buildDotSeparatedText(
                  "لإرسال تذكيرات وإشعارات اختيارية (في حال تفعيلها).",
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomText(
                      text: "مشاركة البيانات",
                      fontWeight: FontWeight.w700,
                      fontSize: getWidth(22),
                      color: AppColors.textColor2D2D,
                      textDirection: TextDirection.rtl,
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
      
                buildDotSeparatedText("لا نبيع بياناتك أبداً."),
      
                buildDotSeparatedText(
                  "قد نشارك معلومات محدودة مع مزوّدي خدمات موثوقين (مثل الاستضافة والتحليلات) لتشغيل التطبيق.",
                ),
                buildDotSeparatedText(
                  "قد نشارك بيانات إذا طُلب ذلك بموجب القانون.",
                ),
                SizedBox(height: getHeight(10)),
      
                CustomText(
                  text:
                      "نحن نشارك فقط أقل قدر ممكن من المعلومات الضرورية لتشغيل التطبيق.",
                  textDirection: TextDirection.rtl,
                  fontWeight: FontWeight.w400,
                  fontSize: getWidth(22),
                  color: AppColors.text6875,
                ),
      
                //
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "خياراتك",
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
                  "يمكنك تعديل أو حذف حسابك في أي وقت من خلال الإعدادات.",
                ),
                buildDotSeparatedText(
                  "يمكنك التحكم في الإشعارات من خلال إعدادات التطبيق أو الجهاز.",
                ),
                buildDotSeparatedText(
                  "يمكنك طلب حذف بياناتك عبر التواصل معنا:",
                ),
      
                GestureDetector(
                  onTap: () async {
                    const String email = 'contact@reciteone.com';
                    const String subject = 'Hello';
                    const String body = 'Your message here';
      
                    try {
                      // Encode subject and body safely
                      final String encodedSubject = Uri.encodeComponent(subject);
                      final String encodedBody = Uri.encodeComponent(body);
      
                      // Option 1: Direct Gmail app intent (Android)
                      final Uri gmailAppUri = Uri(
                        scheme: 'com.google.android.gm',
                        host: 'compose',
                        queryParameters: {
                          'to': email,
                          'subject': encodedSubject,
                          'body': encodedBody,
                        },
                      );
      
                      // Option 2: Gmail web (will ALWAYS open in Chrome/browser if app not available)
                      final Uri gmailWebUri = Uri.parse(
                        'https://mail.google.com/mail/?view=cm&fs=1&tf=1&to=$email&su=$encodedSubject&body=$encodedBody',
                      );
      
                      bool launched = false;
      
                      // Try Gmail app first
                      if (await canLaunchUrl(gmailAppUri)) {
                        await launchUrl(gmailAppUri);
                        launched = true;
                        debugPrint("✅ Gmail app launched");
                      }
                      // If Gmail app not available, ALWAYS open Gmail web in Chrome/browser
                      else {
                        await launchUrl(
                          gmailWebUri,
                          mode: LaunchMode.externalApplication, // Opens in browser
                        );
                        launched = true;
                        debugPrint("✅ Gmail web launched in browser");
                      }
      
                    } catch (e) {
                      // If everything fails, show error message
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Could not open email app. Please try again.'),
                          duration: Duration(seconds: 3),
                        ),
                      );
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: CustomText(
                      text: "contact@reciteone.com",
                      fontWeight: FontWeight.w400,
                      fontSize: getWidth(20),
                      color: AppColors.primaryColor,
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                ),              SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "تقنيات الأمان",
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
      
                CustomText(
                  text:
                      "نستخدم وسائل حماية قياسية في المجال. ورغم أنه لا يوجد نظام آمن 100%، فإننا ملتزمون بحماية معلوماتك.",
                  fontWeight: FontWeight.w500,
                  fontSize: getWidth(22),
                  color: AppColors.text6875,
                  textDirection: TextDirection.rtl,
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "التحديثات",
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
                      "قد نقوم بتحديث هذه السياسة. في حال قمنا بذلك، سننشر التغييرات داخل التطبيق. استمرارك في الاستخدام يعني موافقتك على السياسة المحدَّثة.",
                  fontWeight: FontWeight.w400,
                  fontSize: getWidth(22),
                  color: AppColors.text6875,
                  textDirection: TextDirection.rtl,
                ),
      
                SizedBox(height: getHeight(21)),
      
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "تواصل معنا",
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
      
      
                GestureDetector(
                  onTap: () async {
                    const String email = 'contact@reciteone.com';
                    const String subject = 'Hello';
                    const String body = 'Your message here';
      
                    try {
                      // Encode subject and body safely
                      final String encodedSubject = Uri.encodeComponent(subject);
                      final String encodedBody = Uri.encodeComponent(body);
      
                      // Option 1: Direct Gmail app intent (Android)
                      final Uri gmailAppUri = Uri(
                        scheme: 'com.google.android.gm',
                        host: 'compose',
                        queryParameters: {
                          'to': email,
                          'subject': encodedSubject,
                          'body': encodedBody,
                        },
                      );
      
                      // Option 2: Gmail web (will ALWAYS open in Chrome/browser if app not available)
                      final Uri gmailWebUri = Uri.parse(
                        'https://mail.google.com/mail/?view=cm&fs=1&tf=1&to=$email&su=$encodedSubject&body=$encodedBody',
                      );
      
                      bool launched = false;
      
                      // Try Gmail app first
                      if (await canLaunchUrl(gmailAppUri)) {
                        await launchUrl(gmailAppUri);
                        launched = true;
                        debugPrint("✅ Gmail app launched");
                      }
                      // If Gmail app not available, ALWAYS open Gmail web in Chrome/browser
                      else {
                        await launchUrl(
                          gmailWebUri,
                          mode: LaunchMode.externalApplication, // Opens in browser
                        );
                        launched = true;
                        debugPrint("✅ Gmail web launched in browser");
                      }
      
                    } catch (e) {
                      // If everything fails, show error message
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Could not open email app. Please try again.'),
                          duration: Duration(seconds: 3),
                        ),
                      );
                    }
                  },
                  child: CustomText(
                    text: "contact@reciteone.com",
                    fontWeight: FontWeight.w400,
                    fontSize: getWidth(20),
                    color: AppColors.primaryColor,
                    textDirection: TextDirection.rtl,
                  ),
                ),
      
      
      
                SizedBox(height: getHeight(10)),
      
                CustomText(
                  text: "آخر تحديث 🗓️ أكتوبر 2025",
                  fontWeight: FontWeight.w400,
                  fontSize: getWidth(22),
                  color: AppColors.textColor2D2D,
                  textDirection: TextDirection.rtl,
                ),
      
                //
                SizedBox(height: getHeight(100)),
                // buildDotSeparatedText(
                //   "البريد الإلكتروني: support@absolutelyastrology.com",
                // ),
                // buildDotSeparatedText("الهاتف: +123 456 7890"),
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
