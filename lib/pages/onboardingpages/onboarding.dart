import 'package:flutter/material.dart';
import 'package:mapharma/pages/authpages/loginpage.dart';
import 'package:mapharma/pages/onboardingpages/page1.dart';
import 'package:mapharma/pages/onboardingpages/page2.dart';
import 'package:mapharma/pages/onboardingpages/page3.dart';
import 'package:mapharma/tools/color.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: thirdColor,
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            children: const [
              Onbordingpage1(),
              Onbordingpage3(),
              Onbordingpage2(),
            ],
          ),
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: 3,
                    effect: const ExpandingDotsEffect(
                      activeDotColor: primaryColor,
                      dotHeight: 10,
                      dotWidth: 10,
                      expansionFactor: 4,
                      spacing: 8,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 60,left: 40,right: 40,),
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginPage(),));
                      }, 
                      style: ElevatedButton.styleFrom(
                        backgroundColor: thirdColor,
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15), // Bord arrondi
                        ),
                      ),
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.all(10),
                          child: const Text(
                            'Commencer',
                            style: TextStyle(
                              color: secondaryColor,
                              fontFamily: 'Gendy',
                              fontSize: 24,
                              ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}