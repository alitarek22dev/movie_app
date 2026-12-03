class OnboardingItem {
  final String image;
  final String title;
  final String description;
  final String buttonLabel;
  final bool showBackButton;

  const OnboardingItem({
    required this.image,
    required this.title,
    required this.description,
    required this.buttonLabel,
    this.showBackButton = false,
  });
}