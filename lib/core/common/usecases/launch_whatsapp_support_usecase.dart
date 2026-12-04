import 'package:bookie_buddy_web/utils/open_external_applications.dart';

class LaunchWhatsappSupportUsecase {
  const LaunchWhatsappSupportUsecase();

  Future<void> call() async {
    await OpenExternalApplications.launchWhatsApp(
      phone: '+919744898185',
      message: 'Hi Team, I need support',
    );
  }
}
