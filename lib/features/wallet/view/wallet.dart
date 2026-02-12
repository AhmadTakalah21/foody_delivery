import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart';
import 'package:pn_fl_foody_delivery/global/di/di.dart';
import 'package:pn_fl_foody_delivery/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_delivery/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_delivery/theme/theme.dart';
import 'package:pn_fl_foody_delivery/widget/column_builder.dart';

abstract class WalletViewCallBacks {
  void onPageChanged(int index);
  void onTapSelected(int index, String type);
  void onTryAgainTap();
  Future<void> onRefresh();
}

class WalletView extends StatelessWidget {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<WalletCubit>(),
      child: const WalletScreen(),
    );
  }
}

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen>
    implements WalletViewCallBacks {
  late final WalletCubit walletCubit = context.read();
  final tabBarList = ["today", "other"];

  int selectedTabBar = 0;

  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    walletCubit.getWallet(tabBarList[selectedTabBar]);
  }

  @override
  void onPageChanged(int index) {
    setState(() {
      selectedTabBar = index;
    });
    walletCubit.getWallet(tabBarList[selectedTabBar]);
  }

  @override
  void onTapSelected(int index, String type) {
    setState(() {
      selectedTabBar = index;
      pageController.jumpToPage(selectedTabBar);
    });
    walletCubit.getWallet(type);
  }

  @override
  Future<void> onRefresh() async => onTryAgainTap();

  @override
  void onTryAgainTap() => walletCubit.getWallet(tabBarList[selectedTabBar]);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 20.0,
        title: Text("earnings".tr(), style: bold18Black),
      ),
      body: Column(
        children: [
          tabBar(),
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: onPageChanged,
              children: List.generate(
                tabBarList.length,
                (index) => earningList(),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget earningList() {
    return BlocBuilder<WalletCubit, WalletState>(
      builder: (context, state) {
        if (state is WalletLoading) {
          return const LogoLoadingIndicator(size: 150);
        } else if (state is WalletSuccess) {
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(fixPadding * 2.0,
                  fixPadding * 2.0, fixPadding * 2.0, fixPadding),
              children: [
                totalEarningInfo("\$${state.totalEarnings.toStringAsFixed(2)}"),
                heightSpace,
                ColumnBuilder(
                  itemCount: state.orders.length,
                  itemBuilder: (context, index) {
                    final earning = state.orders[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: fixPadding),
                      padding: const EdgeInsets.all(fixPadding),
                      decoration: BoxDecoration(
                        color: whiteColor,
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: boxShadow,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    text: "${"order_id".tr()}: ",
                                    style: medium14Grey,
                                    children: [
                                      TextSpan(
                                        text: earning.orderId,
                                        style: semibold14Black,
                                      ),
                                    ],
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                height5Space,
                                Text.rich(
                                  TextSpan(
                                    text: "${"date".tr()}: ",
                                    style: medium14Grey,
                                    children: [
                                      TextSpan(
                                        text: earning.orderDate,
                                        style: semibold14Black,
                                      ),
                                    ],
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                )
                              ],
                            ),
                          ),
                          widthSpace,
                          Text(
                            "\$${earning.totalPrice.toStringAsFixed(2)}",
                            style: bold16Primary,
                          )
                        ],
                      ),
                    );
                  },
                ),
                if (state.orders.length < 6)
                  SizedBox(height: (6 - state.orders.length) * 80),
              ],
            ),
          );
        } else if (state is WalletEmpty) {
          return MainErrorWidget(
            height: MediaQuery.sizeOf(context).height / 3,
            error: state.message,
          );
        } else if (state is WalletFail) {
          return MainErrorWidget(
            height: MediaQuery.sizeOf(context).height / 3,
            error: state.error,
            onTryAgainTap: onTryAgainTap,
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget totalEarningInfo(String amount) {
    return Container(
      padding: const EdgeInsets.all(fixPadding * 1.5),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: recColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
                selectedTabBar == 0
                    ? "today_earnings".tr()
                    : "all_earnings".tr(),
                style: bold18Primary),
          ),
          widthSpace,
          Text(amount, style: bold18Primary)
        ],
      ),
    );
  }

  Widget tabBar() {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: fixPadding, vertical: fixPadding * 1.5),
      width: double.maxFinite,
      color: recColor,
      child: Row(
        children: List.generate(
          tabBarList.length,
          (index) {
            return Expanded(
              child: GestureDetector(
                onTap: () => onTapSelected(index, tabBarList[index]),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: fixPadding),
                  padding: const EdgeInsets.all(fixPadding * 0.8),
                  decoration: BoxDecoration(
                    color: selectedTabBar == index ? primaryColor : whiteColor,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    tabBarList[index].tr(),
                    style: selectedTabBar == index
                        ? semibold16White
                        : semibold16Black,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
