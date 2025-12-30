import 'package:flutter/material.dart';

import '../../../../core/const/app_colors.dart';
import '../../../../core/const/app_sizes.dart';
import '../../../../core/global_widget/custom_appbar.dart';
import '../../../../core/global_widget/custom_text.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        ///  عن
        title: "من نحن",
        fontWeight: FontWeight.w700,
        size: 20,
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
                text: "من نحن",
                fontWeight: FontWeight.w700,
                fontSize: getWidth(22),
                color: AppColors.textColor2D2D,
              ),

              SizedBox(height: getHeight(10)),
              CustomText(
                text:
                    "\"Recite One\" منصة تربوية رائدة، تُعنى بتعليم القرآن الكريم وتيسير سُبُل التفاعل معه تلاوةً وتدبّرًا، وفق منهج متكامل يجمع بين الأصالة والابتكار، ويستند إلى القواعد الراسخة في علم التجويد ومقاصد التربية القرآنية.",
                fontWeight: FontWeight.w400,
                textDirection: TextDirection.rtl,

                fontSize: getWidth(22),
                color: AppColors.textColorF85,
              ),
              SizedBox(height: getHeight(21)),

              CustomText(
                text:
                    "نُقدّم تجربة تعليمية متكاملة، تُخاطب العقل والقلب معًا، وتساعد المتعلّم على بناء علاقة يومية مع القرآن الكريم، تتمثل في صدق الإقبال عليه بالقراءة والتدبر والفهم، والتبصر والاهتداء، وذلك من خلال أدوات مبسّطة، ومسارات مدروسة، وأساليب تعليمية حديثة تراعي خصوصية كل مرحلة.",
                fontWeight: FontWeight.w400,
                fontSize: getWidth(22),
                color: AppColors.textColorF85,
                textDirection: TextDirection.rtl,
              ),

              SizedBox(height: getHeight(21)),

              CustomText(
                text:
                    'منصة "Recite One" هي رحلة تعليمية متكاملة تبدأ بتعلّم قواعد التجويد وفق روايتي ورش وحفص، وتمكّن المتعلّم من الانتقال من مبتدئ إلى متقن عبر خطوات يسيرة لا تتجاوز دقائق يوميًا، ضمن تجربة ميسّرة تُراعي الإتقان التدريجي وتحتفي بالإنجاز من خلال شهادة ختامية توثّق المسار.',
                fontWeight: FontWeight.w400,
                fontSize: getWidth(22),
                color: AppColors.textColorF85,
                textDirection: TextDirection.rtl,
              ),

              SizedBox(height: getHeight(21)),

              CustomText(
                text:
                    'يحمل اسم "Recite One" أكثر من معنى؛ فالتلاوة (Recite) تمثّل البداية الأولى لتعلّم القرآن الكريم، و(One)  تشير إلى أن كل رحلة تبدأ بخطوة واحدة، بخطوة صغيرة لكنها تصنع فارقًا كبيرًا في بناء علاقة راسخة مع كتاب الله.',
                fontWeight: FontWeight.w400,
                fontSize: getWidth(22),
                color: AppColors.textColorF85,
                textDirection: TextDirection.rtl,
              ),

              SizedBox(height: getHeight(40)),
            ],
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
            textAlign: TextAlign.end,
            text: text,
            fontWeight: FontWeight.w400,
            fontSize: getWidth(16, maxWidth: 18),
            color: AppColors.textColorF85,
          ),
        ),
        Container(
          margin: EdgeInsets.only(right: 15, left: 10, top: 10, bottom: 10),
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
