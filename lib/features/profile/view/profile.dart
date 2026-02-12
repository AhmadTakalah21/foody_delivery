import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/ic.dart';
import 'package:iconify_flutter/icons/icon_park_solid.dart';
import 'package:iconify_flutter/icons/ion.dart';
import 'package:iconify_flutter/icons/majesticons.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:pn_fl_foody_delivery/features/app_manager/cubit/app_manager_cubit.dart';
import 'package:pn_fl_foody_delivery/features/auth/cubit/auth_cubit.dart';
import 'package:pn_fl_foody_delivery/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_delivery/theme/theme.dart';

abstract class ProfileViewCallBacks {
  void onEditProfileTap();
  void onNotificationsTap();
  void onSettingsTap();
  void onTermsAndConditionsTap();
  void onPrivacyPolicyTap();
  void onHelpAndSupportTap();
  void onShowDialogTap(BuildContext context);
  void onCancelTap();
  void onLogoutTap();
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProfileScreen();
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    implements ProfileViewCallBacks {
  late final AuthCubit authCubit = context.read();

  @override
  void onEditProfileTap() => Navigator.pushNamed(context, '/editProfile');

  @override
  void onHelpAndSupportTap() => Navigator.pushNamed(context, '/helpAndSupport');

  @override
  void onNotificationsTap() => Navigator.pushNamed(context, '/notification');

  @override
  void onPrivacyPolicyTap() => Navigator.pushNamed(context, '/privacyPolicy');

  @override
  void onSettingsTap() => Navigator.pushNamed(context, '/settings');

  @override
  void onTermsAndConditionsTap() =>
      Navigator.pushNamed(context, '/termsAndCondition');

  @override
  Future<dynamic> onShowDialogTap(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          clipBehavior: Clip.hardEdge,
          insetPadding: const EdgeInsets.all(fixPadding * 2.0),
          backgroundColor: whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(fixPadding * 2.0),
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        "assets/profile/logout.png",
                        height: 57.0,
                        width: 57.0,
                      ),
                    ),
                    heightSpace,
                    Text(
                      "sure_logout".tr(),
                      style: semibold18Black,
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: onCancelTap,
                      child: Container(
                        padding: const EdgeInsets.all(fixPadding * 1.1),
                        width: double.maxFinite,
                        color: primaryColor,
                        alignment: Alignment.center,
                        child: Text(
                          "cancel".tr(),
                          style: bold18White,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                  widthBox(fixPadding * 0.3),
                  Expanded(
                    child: GestureDetector(
                      onTap: onLogoutTap,
                      child: Container(
                        padding: const EdgeInsets.all(fixPadding * 1.1),
                        width: double.maxFinite,
                        color: primaryColor,
                        alignment: Alignment.center,
                        child: BlocConsumer<AuthCubit, AuthState>(
                          listener: (context, state) {
                            if (state is SignOutSuccess) {
                              Navigator.pushNamedAndRemoveUntil(
                                  context, '/signin', (route) => false);
                            } else if (state is SignInFail) {
                              // TODO : romeve this and use comment
                              // MainSnackBar.showErrorMessage(
                              //     context, state.error);
                              Navigator.pushNamedAndRemoveUntil(
                                  context, '/signin', (route) => false);
                            }
                          },
                          builder: (context, state) {
                            if (state is SignInLoading) {
                              return const LoadingIndicator(size: 30);
                            }
                            return Text(
                              "logout".tr(),
                              style: bold18White,
                              overflow: TextOverflow.ellipsis,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  void onCancelTap() => Navigator.pop(context);

  @override
  void onLogoutTap() => authCubit.signOut();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppManagerCubit, AppManagerState>(
      listener: (context, state) {
        if (state is LanguageChanged) {
          setState(() {});
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: whiteColor,
          centerTitle: false,
          title: Text("profile".tr(), style: bold18Black),
        ),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
              fixPadding * 2.0, fixPadding * 4.0),
          children: [
            userInfo(),
            heightSpace,
            heightSpace,
            optionWidget(Mdi.bell, "notifications".tr(), onNotificationsTap),
            heightSpace,
            heightSpace,
            optionWidget(
                MaterialSymbols.settings, "settings".tr(), onSettingsTap),
            heightSpace,
            heightSpace,
            optionWidget(
              Ion.document_text,
              "terms_and_conditions".tr(),
              onTermsAndConditionsTap,
            ),
            heightSpace,
            heightSpace,
            optionWidget(
              IconParkSolid.info,
              "privacy_policy".tr(),
              onPrivacyPolicyTap,
            ),
            heightSpace,
            heightSpace,
            optionWidget(
              Ic.baseline_headphones,
              "help_and_support".tr(),
              onHelpAndSupportTap,
            ),
            heightSpace,
            heightSpace,
            optionWidget(
              Majesticons.logout,
              "logout".tr(),
              () => onShowDialogTap(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget optionWidget(String icon, String title, Function() onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(fixPadding),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: boxShadow,
        ),
        child: Row(
          children: [
            Container(
              height: 30.0,
              width: 30.0,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(5.0),
              ),
              alignment: Alignment.center,
              child: Iconify(icon, size: 20.0, color: primaryColor),
            ),
            widthSpace,
            Expanded(child: Text(title, style: semibold14Black)),
            widthSpace,
            const Icon(Icons.arrow_forward_ios, color: blackColor, size: 16.0)
          ],
        ),
      ),
    );
  }

  Widget userInfo() {
    return Row(
      children: [
        Container(
          height: 50.0,
          width: 50.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            image: const DecorationImage(
              image: AssetImage("assets/profile/user-image.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        widthSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Perry Piterson",
                style: semibold16Black,
                overflow: TextOverflow.ellipsis,
              ),
              heightBox(3.0),
              const Text(
                "+91 9758462548",
                style: medium14Grey,
                overflow: TextOverflow.ellipsis,
              )
            ],
          ),
        ),
        widthSpace,
        GestureDetector(
          onTap: onEditProfileTap,
          child: Container(
            height: 30.0,
            width: 30.0,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(5.0),
            ),
            alignment: Alignment.center,
            child: const Iconify(
              MaterialSymbols.edit_rounded,
              color: whiteColor,
              size: 20.0,
            ),
          ),
        ),
      ],
    );
  }
}
