import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_delivery/features/history/cubit/history_cubit.dart';
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart';
import 'package:pn_fl_foody_delivery/global/di/di.dart';
import 'package:pn_fl_foody_delivery/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_delivery/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_delivery/theme/theme.dart';
import 'package:pn_fl_foody_delivery/widget/column_builder.dart';

abstract class HistoryViewCallBacks {
  void onTryAgainTap();
  Future<void> onRefresh();
  void onPageChanged(int index);
  void onTapSelected(int index);
  void fetchData();
}

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<HistoryCubit>(),
      child: const HistoryScreen(),
    );
  }
}

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin
    implements HistoryViewCallBacks {
  late final HistoryCubit historyCubit = context.read();

  final tabList = ["all", "delivered", "pending", "rejected"];
  int selectedTab = 0;
  PageController pageController = PageController();
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: tabList.length, vsync: this);
    fetchData();
  }

  @override
  void fetchData() => historyCubit.getOrders(tabList[selectedTab]);

  @override
  void onPageChanged(int index) {
    setState(() {
      selectedTab = index;
      tabController.animateTo(selectedTab);
    });
    fetchData();
  }

  @override
  void onTapSelected(int index) {
    setState(() {
      selectedTab = index;
      pageController.jumpToPage(selectedTab);
    });
    fetchData();
  }

  @override
  void onTryAgainTap() => fetchData();

  @override
  Future<void> onRefresh() async => onTryAgainTap();

  @override
  void dispose() {
    pageController.dispose();
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 20.0,
        title: Text("history".tr(), style: bold18Black),
      ),
      body: Column(
        children: [
          tabBar(),
          heightBox(2.0),
          Expanded(
            child: PageView(
              onPageChanged: onPageChanged,
              physics: const BouncingScrollPhysics(),
              controller: pageController,
              children: List.generate(tabList.length, (index) => ordersList()),
            ),
          ),
        ],
      ),
    );
  }

  Widget ordersList() {
    return BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        if (state is HistoryLoading) {
          return const LogoLoadingIndicator(size: 150);
        } else if (state is HistorySuccess) {
          int lenghtOfAllOrders = 0;
          for (var history in state.historyModels) {
            lenghtOfAllOrders += history.orders.length;
          }
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: state.historyModels.length + 1,
              itemBuilder: (context, index) {
                if (index == state.historyModels.length) {
                  if (lenghtOfAllOrders < 3) {
                    return SizedBox(height: (3 - lenghtOfAllOrders) * 150);
                  } else {
                    return const SizedBox.shrink();
                  }
                }
                final historyModel = state.historyModels[index];
                return listContent(historyModel);
              },
            ),
          );
        } else if (state is HistoryEmpty) {
          return MainErrorWidget(
            height: MediaQuery.sizeOf(context).height / 3,
            error: state.message,
            tryAgainTitle: "refresh".tr(),
            onTryAgainTap: onTryAgainTap,
          );
        } else if (state is HistoryFail) {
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

  Widget listContent(HistoryModel history) {
    final Widget ordersList;
    if (history.orders.isEmpty) {
      ordersList = MainErrorWidget(error: "no_orders".tr());
    } else {
      ordersList = ColumnBuilder(
        itemCount: history.orders.length,
        itemBuilder: (context, index) {
          final order = history.orders[index];
          return Container(
            margin: const EdgeInsets.symmetric(
                horizontal: fixPadding * 2.0, vertical: fixPadding),
            child: Container(
              clipBehavior: Clip.hardEdge,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: boxShadow,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(fixPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        orderInfo("order_id".tr(), order.orderId),
                        height5Space,
                        orderInfo("date".tr(), order.orderDate),
                        height5Space,
                        orderInfo("payment_method".tr(), order.paymentMethod),
                      ],
                    ),
                  ),
                  statusAndAmountBox(order)
                ],
              ),
            ),
          );
        },
      );
    }
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding * 2.0, vertical: fixPadding * 1.3),
          width: double.maxFinite,
          color: recColor,
          child: Text(
            history.title.tr(),
            style: semibold16Black,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: fixPadding),
          child: ordersList,
        )
      ],
    );
  }

  Widget statusAndAmountBox(OrderModel order) {
    final Color color;
    if (order.status == "Pending") {
      color = const Color(0xFFFFA500);
    } else if (order.status == "Delivered") {
      color = primaryColor;
    } else if (order.status == "Rejected") {
      color = const Color(0xFFFF3D00);
    } else {
      color = const Color(0xFF000000);
    }
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.all(fixPadding),
      decoration: BoxDecoration(color: color.withOpacity(0.1)),
      child: Row(
        children: [
          Expanded(
            child: Text(
              order.status,
              style: bold16White.copyWith(color: color),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          widthSpace,
          Text(
            "\$${order.totalPrice.toStringAsFixed(2)}",
            style: bold16White.copyWith(color: color),
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  Widget orderInfo(String title, String info) {
    return Text.rich(
      TextSpan(
        text: "$title: ",
        style: medium14Grey,
        children: [TextSpan(text: info, style: semibold14Black)],
      ),
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget tabBar() {
    return Container(
      width: double.maxFinite,
      color: recColor,
      child: TabBar(
        controller: tabController,
        isScrollable: true,
        indicatorPadding: EdgeInsets.zero,
        dividerColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        labelPadding: EdgeInsets.zero,
        tabAlignment: TabAlignment.center,
        padding: const EdgeInsets.symmetric(horizontal: fixPadding * 1.25),
        tabs: List.generate(
          tabList.length,
          (index) {
            return GestureDetector(
              onTap: () => onTapSelected(index),
              child: Container(
                margin: const EdgeInsets.symmetric(
                    horizontal: fixPadding * 0.75, vertical: fixPadding * 1.3),
                padding: const EdgeInsets.symmetric(
                    vertical: fixPadding * 0.8, horizontal: fixPadding * 3.0),
                decoration: BoxDecoration(
                  color: selectedTab == index ? primaryColor : whiteColor,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Text(
                  tabList[index].tr(),
                  style:
                      selectedTab == index ? semibold16White : semibold16Black,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
