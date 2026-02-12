import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pn_fl_foody_delivery/features/screens.dart';
import 'package:pn_fl_foody_delivery/theme/theme.dart';

class MaterialAppView extends StatefulWidget {
  const MaterialAppView({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  State<MaterialAppView> createState() => _MaterialAppViewState();
}

class _MaterialAppViewState extends State<MaterialAppView> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        statusBarColor: primaryColor,
        statusBarIconBrightness: Brightness.light,
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Foody delivery',
        theme: themeData,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        onGenerateRoute: (settings) => routes(settings, widget.initialRoute),
      ),
    );
  }

  Route<dynamic>? routes(settings, String initialRoute) {
    switch (settings.name) {
      case '/':
        return PageTransition(
          child: SplashView(initialRoute: initialRoute),
          type: PageTransitionType.fade,
          settings: settings,
        );
      case '/signin':
        return PageTransition(
          child: const SignInView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/signup':
        return PageTransition(
          child: const SignUpView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/verification':
        return PageTransition(
          child: const VerificationScreen(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/bottomBar':
        return PageTransition(
          child: const BottomBar(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/home':
        return PageTransition(
          child: const HomeView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/orderDetail':
        return PageTransition(
          child: const OrderDetailsView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/trackOrder':
        return PageTransition(
          child: const TrackOrderView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/chat':
        return PageTransition(
          child: const ChatView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/wallet':
        return PageTransition(
          child: const WalletView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/history':
        return PageTransition(
          child: const HistoryView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/Profile':
        return PageTransition(
          child: const ProfileView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/notification':
        return PageTransition(
          child: const NotificationView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/editProfile':
        return PageTransition(
          child: const EditProfileView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/settings':
        return PageTransition(
          child: const SettingsView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/termsAndCondition':
        return PageTransition(
          child: const TermsAndConditionView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/privacyPolicy':
        return PageTransition(
          child: const PrivacyPolicyView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/helpAndSupport':
        return PageTransition(
          child: const HelpAndSupportView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      default:
        return null;
    }
  }
}
