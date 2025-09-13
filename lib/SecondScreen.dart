import 'package:flutter/material.dart';

class Secondscreen extends StatefulWidget {
  const Secondscreen({super.key});

  @override
  State<Secondscreen> createState() => _SecondscreenState();
}

class _SecondscreenState extends State<Secondscreen> {
  @override



    final PageController _pageController = PageController();
    int _currentPage = 0;
    final List<Map<String, String>> onboardingData = [
      {
        //"image1": "assets/images/Rectangle 4.png", // ■■■■ ■■■■■
        "image2": "assets/images/jupiter.png", // ■■■■ ■■■■■
        "title": "Jupiter",
        //"subtitle": "Mohammed"
      },
      {
        //"image1": "assets/images/Rectangle 4.png",
        "image2": "assets/images/mercury.png",
        "title": "mercury",
        //"subtitle": "Mohammed"
      },
      {
        //"image1": "assets/images/Rectangle 4.png",
        "image2": "assets/images/mars.png",
        "title": "mars",
        //"subtitle": "Mohammed"
      },
    ];
    void _goToPage(int page) {
      if (page >= 0 && page < onboardingData.length) {
        _pageController.animateToPage(
          page,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    }
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.black,
        body:Stack(
        children: [
        Image.asset('assets/images/Rectangle 4.png'),


        PageView.builder(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _currentPage = index;
            });
          },
          itemCount: onboardingData.length,
          itemBuilder: (context, index) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 250),
               // Image.asset(onboardingData[index]["image1"]!, height: 100,width: 300,),
                //const SizedBox(height: 30),
                Image.asset(onboardingData[index]["image2"]!, height: 300,width: 300,),
                const SizedBox(height: 30),
                Text(
                  onboardingData[index]["title"]!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                // Text(
                //   onboardingData[index]["subtitle"]!,
                //   style: const TextStyle(fontSize: 16, color: Colors.white),
                // ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (index > 0)
                      IconButton(
                        icon: const Icon(Icons.arrow_back, size: 32),
                        onPressed: () => _goToPage(index - 1),
                      )
                    else
                      const SizedBox(width: 48),
                    if (index < onboardingData.length - 1)
                      IconButton(
                        icon: const Icon(Icons.arrow_forward, size: 32),
                        onPressed: () => _goToPage(index + 1),
                      )
                    else
                      const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            );
          },
        ),
        ],
      )
      );
    }
  }

//     return Scaffold(
//       backgroundColor: Colors.black,
// body: Stack(
//   children: [
//     Image.asset('assets/images/Rectangle 4.png',width: double.infinity,),
//     Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: [Colors.transparent,]),
//       ),
//     )
//   ],
// ),
//     ) ;
//   }
// }
