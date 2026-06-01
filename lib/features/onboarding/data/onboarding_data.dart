import '../models/onboarding_page_model.dart';

class OnboardingData {
  static List<OnboardingPageModel> getPages() {
    return const [
      OnboardingPageModel(
        title: 'Discover Amazing Content',
        description: 'Explore a world of knowledge and connect with creators',
        imagePath: 'assets/onboarding1.png',
      ),
      OnboardingPageModel(
        title: 'Create & Share',
        description: 'Share your ideas and inspire others with your content',
        imagePath: 'assets/onboarding2.png',
      ),
      OnboardingPageModel(
        title: 'Stay Connected',
        description:
            'Get notified about updates and never miss important moments',
        imagePath: 'assets/onboarding3.png',
      ),
    ];
  }
}
