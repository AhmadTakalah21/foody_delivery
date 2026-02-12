import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/ep.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:iconify_flutter/icons/typcn.dart';
import 'package:pn_fl_foody_delivery/features/home/cubit/home_cubit.dart';
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart';
import 'package:pn_fl_foody_delivery/global/di/di.dart';
import 'package:pn_fl_foody_delivery/global/localization/supported_locales.dart';
import 'package:pn_fl_foody_delivery/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_delivery/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_delivery/theme/theme.dart';

abstract class HomeViewCallbacks {
  void onNotificationsTap();
  void onGoOnlineOffline();
  void onOrderTap(OrderModel order);
  void onPageChanged(int index);
  void onTapSelected(int index);
  void onTryAgainTap();
  Future<void> onRefresh();
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<HomeCubit>(),
      child: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> implements HomeViewCallbacks {
  late final HomeCubit homeCubit = context.read();
  bool isOffline = true;

  final tabBarList = ["new_orders", "active_orders"];
  int selectedTabBar = 0;
  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    homeCubit.getOrders(tabBarList[selectedTabBar]);

    checkConnectivity();
    Connectivity().onConnectivityChanged.listen((_) {
      checkConnectivity();
    });
  }

  @override
  void onGoOnlineOffline() => setState(() => isOffline = !isOffline);

  @override
  void onNotificationsTap() => Navigator.pushNamed(context, '/notification');

  @override
  void onOrderTap(OrderModel order) {
    Navigator.pushNamed(context, '/orderDetail', arguments: {
      "isNewOrder": selectedTabBar == 0,
      "order": order,
    });
  }

  @override
  void onTapSelected(int index) {
    setState(() {
      selectedTabBar = index;
      pageController.jumpToPage(selectedTabBar);
    });
    homeCubit.getOrders(tabBarList[selectedTabBar]);
  }

  @override
  void onPageChanged(int index) {
    setState(() {
      selectedTabBar = index;
    });
    homeCubit.getOrders(tabBarList[selectedTabBar]);
  }

  Future<void> checkConnectivity() async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    setState(() {
      if (connectivityResult.contains(ConnectivityResult.none)) {
        isOffline = true;
      } else {
        isOffline = false;
      }
    });
  }

  @override
  Future<void> onRefresh() async => onTryAgainTap();

  @override
  void onTryAgainTap() => homeCubit.getOrders(tabBarList[selectedTabBar]);

  @override
  void dispose() {
    pageController.dispose();
    homeCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75.0,
        automaticallyImplyLeading: false,
        backgroundColor: primaryColor,
        centerTitle: false,
        titleSpacing: 20.0,
        title: Row(
          children: [
            Container(
              height: 40.0,
              width: 40.0,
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
              child: Text("${"hello".tr()}, Peterson", style: bold15White),
            ),
            widthSpace,
          ],
        ),
        actions: [
          IconButton(
            onPressed: onNotificationsTap,
            icon: const Iconify(
              Ep.bell_filled,
              color: whiteColor,
              size: 22.0,
            ),
          )
        ],
      ),
      body: Column(
        children: [
          goOnlineOffline(),
          Expanded(
            child: isOffline
                ? offlineContent(size)
                : Column(
                    children: [
                      heightBox(fixPadding * 0.2),
                      tabBar(),
                      Expanded(
                        child: PageView(
                          controller: pageController,
                          onPageChanged: onPageChanged,
                          children: List.generate(
                            tabBarList.length,
                            (index) => ordersList(),
                          ),
                        ),
                      )
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget ordersList() {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is OrdersLoading) {
          return const LogoLoadingIndicator(size: 150);
        } else if (state is OrdersSuccess) {
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  vertical: fixPadding, horizontal: fixPadding * 2.0),
              itemCount: state.orders.length,
              itemBuilder: (context, index) {
                final order = state.orders[index];
                return orderTile(order);
              },
            ),
          );
        } else if (state is OrdersEmpty) {
          return MainErrorWidget(
            height: MediaQuery.sizeOf(context).height / 3.5,
            error: state.message,
          );
        } else if (state is OrdersFail) {
          return MainErrorWidget(
            height: MediaQuery.sizeOf(context).height / 3.5,
            error: state.error,
            onTryAgainTap: onTryAgainTap,
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget locationDetail(OrderModel order) {
    return Container(
      width: double.maxFinite,
      color: recColor,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                  fixPadding, fixPadding, fixPadding, fixPadding * 1.5),
              color: recColor,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Column(
                    children: [
                      Iconify(
                        Typcn.location,
                        color: primaryColor,
                        size: 18.0,
                      ),
                      Text(
                        "•\n•\n•",
                        style: TextStyle(height: 0.7, fontSize: 10.0),
                      ),
                      Iconify(
                        MaterialSymbols.navigation,
                        color: primaryColor,
                        size: 18.0,
                      ),
                    ],
                  ),
                  width5Space,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.driverLocation,
                          style: semibold14Black,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Text(
                          "•\n•\n•",
                          style: TextStyle(
                              height: 0.7,
                              fontSize: 8.0,
                              color: Colors.transparent),
                        ),
                        Text(
                          order.customerLocation,
                          style: semibold14Black,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Container(
            height: 30.0,
            width: 30.0,
            decoration: const BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
              ),
            ),
            child: const Icon(Icons.east, color: whiteColor, size: 20.0),
          )
        ],
      ),
    );
  }

  Widget infoWidget(String title, String info) {
    return Text.rich(
      TextSpan(
        text: "$title: ",
        style: medium14Grey,
        children: [
          TextSpan(
            text: info,
            style: semibold14Black,
          )
        ],
      ),
      overflow: TextOverflow.ellipsis,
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
                onTap: () => onTapSelected(index),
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

  Widget offlineContent(Size size) {
    return Container(
      color: primaryColor,
      width: double.maxFinite,
      alignment: Alignment.center,
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(fixPadding * 2.0),
        physics: const BouncingScrollPhysics(),
        children: [
          Center(
            child: Image.asset(
              "assets/home/deliveryBoy.png",
              height: size.height * 0.25,
              fit: BoxFit.cover,
            ),
          ),
          heightSpace,
          heightSpace,
          Text(
            "you_offline".tr(),
            style: bold20White,
            textAlign: TextAlign.center,
          ),
          heightSpace,
          height5Space,
          Text(
            "go_online_accept".tr(),
            style: medium16White,
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }

  Widget goOnlineOffline() {
    return GestureDetector(
      onTap: onGoOnlineOffline,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: fixPadding * 1.5, vertical: fixPadding * 1.2),
        width: double.maxFinite,
        color: recColor,
        child: Row(
          children: [
            Expanded(
              child: Text(
                isOffline ? "go_online".tr() : "go_offline".tr(),
                style: bold20Primary,
              ),
            ),
            widthSpace,
            Icon(
              context.locale == SupportedLocales.english
                  ? Icons.east
                  : Icons.west,
              color: primaryColor,
              size: 26.0,
            )
          ],
        ),
      ),
    );
  }

  Widget orderTile(OrderModel order) {
    return GestureDetector(
      onTap: () => onOrderTap(order),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: fixPadding),
        clipBehavior: Clip.hardEdge,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: whiteColor,
          boxShadow: boxShadow,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(fixPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: infoWidget("order_id".tr(), order.orderId),
                      ),
                      widthSpace,
                      if (selectedTabBar == 0)
                        Text(order.passedDate, style: semibold14Grey),
                      if (selectedTabBar == 1)
                        const CircleAvatar(
                          radius: 5,
                          backgroundColor: primaryColor,
                        ),
                    ],
                  ),
                  height5Space,
                  infoWidget("payment_method".tr(), order.paymentMethod),
                  height5Space,
                  infoWidget(
                    "amount".tr(),
                    "\$${order.totalPrice.toStringAsFixed(2)}",
                  ),
                ],
              ),
            ),
            locationDetail(order),
          ],
        ),
      ),
    );
  }
}
