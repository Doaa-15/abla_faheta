class OnboardingModel {
  final String image;
  final String title;
  final String subtitle;

  OnboardingModel({required this.image, required this.title, required this.subtitle});

  // تأكدي من وجود كلمة static هنا
  static List<OnboardingModel> data = [
  OnboardingModel(
    title: "خُلقِتِ لتكوني ملكة",
    subtitle: "مش مجرد حذاء، دي قطعة من شخصيتك.. اختاري اللي يليق بمقامك الرفيع من كوليكشن أبله فاهيتا",
    image: "assets/images/onboarding1.png",
  ),
 OnboardingModel(
  title: "خطواتكِ بصمة جمال",
  subtitle: "كل خطوة بـ 'أبله فاهيتا' هي حكاية أناقة، صممنا لكِ ما يمنحكِ الراحة والتميز في كل إطلالة",
  image: "assets/images/onboarding2.png",
),
];
}