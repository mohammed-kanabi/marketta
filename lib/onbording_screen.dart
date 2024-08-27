// Import necessary packages
import 'package:animate_do/animate_do.dart'; // For animation effects
import 'package:flutter/material.dart'; // Flutter's core UI package
import 'package:marketta/components_homescreen/final_view.dart';
import 'package:marketta/signinscreen.dart'; // Your sign-in screen
import 'package:smooth_page_indicator/smooth_page_indicator.dart'; // For page indicators
import 'package:lottie/lottie.dart'; // For Lottie animations

// Stateful widget for the introduction page view
class IntroductionPageView extends StatefulWidget {
  const IntroductionPageView({Key? key}) : super(key: key);

  @override
  State<IntroductionPageView> createState() => _IntroductionPageViewState();
}

class _IntroductionPageViewState extends State<IntroductionPageView> {
  // Page controller to control page view transitions
  PageController pageController = PageController(initialPage: 0);
  int currentIndex = 0; // Tracks the current page index

  @override
  void dispose() {
    // Dispose of the page controller to free resources when the widget is destroyed
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set the background color of the screen
      body: Column(
        children: [
          // PageView section (flex: 3)
          Expanded(
            flex: 3,
            child: PageView.builder(
              controller: pageController, // Controls page transitions
              itemCount: listOfItems.length, // Number of pages
              onPageChanged: (newIndex) {
                // Update the currentIndex when the page changes
                setState(() {
                  currentIndex = newIndex;
                });
                print('Page changed to index: $currentIndex');
              },
              physics:
                  const BouncingScrollPhysics(), // Add a bounce effect when scrolling
              itemBuilder: (context, index) {
                // Build each page with its respective content
                return Column(
                  children: [
                    // Container for the animation
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(15, 40, 15, 10),
                        width: 500,
                        height: 325,
                        child: CustomAnimatedWidget(
                          index: index, // Pass the index for custom animation
                          delay: 100, // Animation delay
                          child: Lottie.asset(listOfItems[index]
                              .animationPath), // Lottie animation
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Title with animation
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomAnimatedWidget(
                        index: index,
                        delay: 300, // Animation delay for the title
                        child: Text(
                          listOfItems[index].title, // Page title
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Schyler',
                            fontSize: 25,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Subtitle with animation
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: CustomAnimatedWidget(
                        index: index,
                        delay: 500, // Animation delay for the subtitle
                        child: Text(
                          listOfItems[index].subTitle, // Page subtitle
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Schyler',
                            fontSize: 15,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          // Indicator and button section (flex: 1)
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // Center the content vertically
              children: [
                // Page indicator
                SmoothPageIndicator(
                  controller:
                      pageController, // Link the indicator to the PageView controller
                  count: listOfItems.length, // Number of pages
                  effect: const ExpandingDotsEffect(
                    spacing: 6.0,
                    radius: 10.0,
                    dotWidth: 10.0,
                    dotHeight: 10.0,
                    expansionFactor: 3.8,
                    dotColor: Colors.grey, // Inactive dot color
                    activeDotColor:
                        Color.fromARGB(255, 77, 201, 212), // Active dot color
                  ),
                  onDotClicked: (newIndex) {
                    // Navigate to the clicked page
                    setState(() {
                      currentIndex = newIndex; // Update the current index
                      pageController.animateToPage(
                        newIndex,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    });
                  },
                ),
                const SizedBox(height: 60),
                // Conditional button: "Start" on the last page, "Continue" on other pages
                currentIndex == listOfItems.length - 1
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: PrimaryButton(
                          onTap: () {
                            // Navigate to the sign-in screen on the last page
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const FinalView()),
                            );
                          },
                          text: 'دەست پێ بکە', // "Start" button
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: PrimaryButton(
                          onTap: () {
                            // Navigate to the next page when "Continue" is clicked
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            );
                          },
                          text: 'بەردەوام بە', // "Continue" button
                        ),
                      ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Primary button widget with custom styling
class PrimaryButton extends StatelessWidget {
  final String text; // Button text
  final VoidCallback onTap; // Function to call when the button is pressed

  const PrimaryButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap, // Action when the button is pressed
      style: ElevatedButton.styleFrom(
        fixedSize: const Size(double.maxFinite, 53), // Full-width button
        backgroundColor:
            const Color.fromARGB(255, 77, 201, 212), // Button background color
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(10), // Rounded corners for the button
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Schyler',
          color: Colors.white,
          fontSize: 20,
        ),
      ),
    );
  }
}

// Custom animated widget that applies different animations based on the page index
class CustomAnimatedWidget extends StatelessWidget {
  final int index; // Page index
  final int delay; // Animation delay
  final Widget child; // Child widget to animate

  const CustomAnimatedWidget({
    super.key,
    required this.index,
    required this.delay,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // Apply different animations based on the page index
    return index == 1
        ? FadeInDown(
            delay: Duration(milliseconds: delay),
            child: child,
          )
        : FadeInUp(
            delay: Duration(milliseconds: delay),
            child: child,
          );
  }
}

// Data model class for items in the introduction pages
class Items {
  final String animationPath; // Path to the Lottie animation file
  final String img; // Image asset path (unused in this case)
  final String title; // Title text
  final String subTitle; // Subtitle text

  Items({
    required this.animationPath,
    required this.img,
    required this.title,
    required this.subTitle,
  });
}

// List of items to display in the introduction pages
List<Items> listOfItems = [
  Items(
    img: '',
    animationPath: "assets/animation/kurd1.json", // Path to the first animation
    title: "Marketta بەخێربێت بۆ ", // Welcome text in Kurdish
    subTitle:
        " ئێمە شێوازی بازاڕکردنت دەگۆڕین بە پێشکەشکردنی هەموو ئەو شتانەی کە پێویستتانە لە یەک ئەپی ئاسان بۆ بەکارهێناندا", // Subtitle text
  ),
  Items(
    img: '',
    animationPath: "assets/animation/search.json", // Reusing the same animation
    title:
        " لەگەڵ گەڕانی پێشکەوتووی مارکێتا", // Title text
    subTitle:
        " گەڕانی بێ ماندووبوون-تەنها بنووسە، و مارکێتا لە یەک شوێندا دەتبەستێتەوە بە باشترین بەرهەم و گرێبەست و خزمەتگوزارییەکان.", // Subtitle text
  ),
  Items(
    img: '', // Static image for the third page
    title: "مارکێتا بازاڕکردن خێرا دەکات", // Title text for the third page
    subTitle: "ڕێگەیەکی زیرەکتر و گونجاوتر بۆ بازاڕکردن بدۆزەرەوە-بەخێر بێیت بۆ مارکێتا",
    animationPath: "assets/animation/buy.json", // Subtitle text
  )
];
