import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/intromodel.dart';
import 'package:flutter_application_1/widgets/oageviewwwidget.dart';
import 'package:introduction_screen/introduction_screen.dart';

class Introscreens extends StatelessWidget {
  const Introscreens({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: const Color(0xff212121),
      body: SafeArea(
        child: Column(
          children: [
            // اللوجو ثابت فوق
            SizedBox(
              height: screenSize.height * 0.18,
              child: Image.asset(
                'assets/images/islamilogoconstent.png',
                width: screenSize.width * 0.7,
                fit: BoxFit.contain,
              ),
            ),
            // الانترو سكرين بياخد باقي المساحة بس
            Expanded(
              child: IntroductionScreen(
                nextSemantic: 'Next',
                next: const Text('Next', style: TextStyle(color: Colors.amber)),
                dotsDecorator: const DotsDecorator(
                  activeColor: Colors.amber,
                  color: Colors.grey,
                  size: Size(10, 7),
                  activeSize: Size(22, 7),
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                  ),
                ),
                showBackButton: true,
                back: const Text('Back', style: TextStyle(color: Colors.amber)),
                // ده اللي بيشيل الخط الأحمر: الـ dots ياخدوا مساحة أكبر
                skipOrBackFlex: 1,
                dotsFlex: 2,
                nextFlex: 1,
                globalBackgroundColor: const Color(0xff212121),
                pages: [
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: 'Welcome To Islami App',
                      image: 'assets/images/Group.png',
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: 'Welcome To Islami',
                      description:
                          'We Are Very Excited To Have You In \nOur Community',
                      image: 'assets/images/moscuo.png',
                      descriptionStyle: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 18,
                        fontFamily: 'Janna LT',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: 'Reading the Quran',
                      description: 'Read, and your Lord is the Most Generous',
                      image: 'assets/images/Frame 3.png',
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: 'Bearish',
                      description:
                          'Praise the name of your Lord, the Most High',
                      image: 'assets/images/doaa.png',
                    ),
                  ),
                  build_page_view_model(
                    context,
                    const IntroModel(
                      title: 'Holy Quran Radio',
                      description:
                          'You can listen to the Holy Quran Radio through the application for free and easily',
                      image: 'assets/images/mice.png',
                    ),
                  ),
                ],
                showNextButton: true,
                done: const Text(
                  'Done',
                  style: TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                onDone: () {
                  // On button pressed
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
