import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:iconify_flutter/icons/typcn.dart';
import 'package:pn_fl_foody_delivery/features/orderDetail/cubit/order_details_cubit.dart';
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart';
import 'package:pn_fl_foody_delivery/global/di/di.dart';
import 'package:pn_fl_foody_delivery/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_delivery/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_delivery/theme/theme.dart';

abstract class OrderDetailsViewCallBacks {
  void onTryAgainTap();
}

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final isNewOrder = data["isNewOrder"] as bool;
    final order = data["order"] as OrderModel;
    return BlocProvider(
      create: (context) => get<OrderDetailsCubit>(),
      child: OrderDetailScreen(order: order, isNewOrder: isNewOrder),
    );
  }
}

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({
    super.key,
    required this.order,
    required this.isNewOrder,
  });
  final OrderModel order;
  final bool isNewOrder;

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen>
    implements OrderDetailsViewCallBacks {
  late final OrderDetailsCubit orderDetailsCubit = context.read();

  @override
  void initState() {
    super.initState();
    orderDetailsCubit.getOrderDetails(widget.order.id);
  }

  @override
  void onTryAgainTap() => orderDetailsCubit.getOrderDetails(widget.order.id);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: whiteColor,
        titleSpacing: 0.0,
        title: const Text("ACG1458756", style: bold18Black),
      ),
      body: Center(
        child: ListView(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
              fixPadding * 2.0, fixPadding * 2.0),
          children: [
            BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
              builder: (context, state) {
                if (state is OrderDetailsLoading) {
                  return const LogoLoadingIndicator(size: 150);
                } else if (state is OrderDetailsSuccess) {
                  final details = state.orderDetails;
                  return Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(10.0),
                      boxShadow: boxShadow,
                    ),
                    child: Column(
                      children: [
                        orderInfo(details),
                        locationInfo(details),
                        customerInfo(details),
                        paymentInfo(details.paymentMethod),
                      ],
                    ),
                  );
                } else if (state is OrderDetailsFail) {
                  return MainErrorWidget(
                    error: state.error,
                    onTryAgainTap: onTryAgainTap,
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            )
          ],
        ),
      ),
      bottomNavigationBar: widget.isNewOrder
          ? Row(
              children: [
                Expanded(
                  child: buttonWidget("reject".tr(), () {
                    rejectDialog(context);
                  }),
                ),
                widthBox(3.0),
                Expanded(
                  child: buttonWidget("accept".tr(), () {
                    Navigator.pushNamed(context, '/trackOrder');
                  }),
                ),
              ],
            )
          : buttonWidget("start".tr(), () {
              Navigator.pushNamed(context, '/trackOrder');
            }),
    );
  }

  Future<dynamic> rejectDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(fixPadding * 2.0),
          clipBehavior: Clip.hardEdge,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          backgroundColor: whiteColor,
          child: LayoutBuilder(builder: (context, constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: fixPadding * 2.0, vertical: fixPadding * 1.3),
                  width: double.maxFinite,
                  color: primaryColor,
                  child: Text(
                    "reject_reason".tr(),
                    style: bold18White,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: constraints.maxHeight - 130,
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(fixPadding * 2.0,
                        fixPadding * 1.5, fixPadding * 2.0, fixPadding * 2.0),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("write_reason".tr(), style: medium16Black),
                        heightSpace,
                        height5Space,
                        Container(
                          height: 100.0,
                          decoration: BoxDecoration(
                            color: recColor,
                            borderRadius: BorderRadius.circular(10.0),
                            boxShadow: boxShadow,
                          ),
                          child: TextField(
                            expands: true,
                            minLines: null,
                            maxLines: null,
                            style: medium16Black,
                            cursorColor: primaryColor,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "enter_reason".tr(),
                              hintStyle: medium16Grey,
                              contentPadding: const EdgeInsets.all(fixPadding),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: buttonWidget("cancel".tr(), () {
                        Navigator.pop(context);
                      }),
                    ),
                    widthBox(fixPadding * 0.3),
                    Expanded(
                      child: buttonWidget("send".tr(), () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }),
                    )
                  ],
                )
              ],
            );
          }),
        );
      },
    );
  }

  Widget buttonWidget(String title, Function() onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(fixPadding * 1.3),
        width: double.maxFinite,
        color: primaryColor,
        child: Text(
          title,
          style: bold18White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget paymentInfo(String paymentMethod) {
    return Column(
      children: [
        Container(
          width: double.maxFinite,
          color: recColor,
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding, vertical: fixPadding * 1.2),
          child: Text(
            "payment".tr(),
            style: bold16Primary,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding, vertical: fixPadding * 1.5),
          child: Row(
            children: [
              Expanded(
                child: Text("payment_method".tr(), style: semibold14Black),
              ),
              widthSpace,
              Text(paymentMethod, style: semibold14Black)
            ],
          ),
        )
      ],
    );
  }

  Widget customerInfo(OrderDetailsModel order) {
    return Column(
      children: [
        Container(
          width: double.maxFinite,
          color: recColor,
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding, vertical: fixPadding * 1.2),
          child: Text(
            "customer".tr(),
            style: bold16Primary,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding, vertical: fixPadding * 1.5),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: Text("name".tr(), style: semibold14Black)),
                  widthSpace,
                  Text(order.customerName, style: semibold14Black),
                ],
              ),
              heightSpace,
              Row(
                children: [
                  Expanded(
                    child: Text("phone_number".tr(), style: semibold14Black),
                  ),
                  widthSpace,
                  Text(order.customerPhone, style: semibold14Black),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget locationInfo(OrderDetailsModel order) {
    return Column(
      children: [
        Container(
          width: double.maxFinite,
          color: recColor,
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding, vertical: fixPadding * 1.2),
          child: Text(
            "location".tr(),
            style: bold16Primary,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding, vertical: fixPadding * 1.5),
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
                      order.customerLocation,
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
                      order.driverLocation,
                      style: semibold14Black,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget orderInfo(OrderDetailsModel order) {
    return Column(
      children: [
        Container(
          width: double.maxFinite,
          color: primaryColor,
          padding: const EdgeInsets.symmetric(
              horizontal: fixPadding, vertical: fixPadding * 1.3),
          child: Text(
            "${"order_id".tr()} : ${order.orderId}",
            style: bold16White,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              vertical: fixPadding * 1.5, horizontal: fixPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...order.items.map(
                (item) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      orderinfoWidget(
                          item.name, "\$${item.price.toStringAsFixed(2)}"),
                      heightSpace,
                    ],
                  );
                },
              ),
              orderinfoWidget("delivery_charge".tr(),
                  "\$${order.deliveryPrice.toStringAsFixed(2)}"),
              heightSpace,
              totalPrice(order.totalPrice.toStringAsFixed(2)),
            ],
          ),
        ),
      ],
    );
  }

  Widget totalPrice(String totalPrice) {
    return Row(
      children: [
        Expanded(child: Text("total".tr(), style: bold14Primary)),
        width5Space,
        Text("\$$totalPrice", style: bold14Primary)
      ],
    );
  }

  Widget orderinfoWidget(String title, String price) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: semibold14Black,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        widthSpace,
        Text(price, style: semibold14Black)
      ],
    );
  }
}
