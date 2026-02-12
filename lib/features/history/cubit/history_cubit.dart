import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

import 'package:pn_fl_foody_delivery/features/history/service/history_service.dart';
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart';
import 'package:pn_fl_foody_delivery/global/utils/utils.dart';

part 'history_state.dart';

@injectable
class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit(this.historyService) : super(HistoryInitial());
  final HistoryService historyService;

  final allOrders = [
    const OrderModel(
      id: 1,
      orderId: "PCG1458756",
      paymentMethod: "Cash on delivery",
      totalPrice: 24.00,
      driverLocation: "Unknown",
      customerLocation: "Unknown",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Rejected",
    ),
    const OrderModel(
      id: 2,
      orderId: "PCG1458756",
      paymentMethod: "Online",
      totalPrice: 34.00,
      driverLocation: "Unknown",
      customerLocation: "Unknown",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Delivered",
    ),
    const OrderModel(
      id: 3,
      orderId: "DCG1458756",
      paymentMethod: "Online",
      totalPrice: 20.00,
      driverLocation: "Unknown",
      customerLocation: "Unknown",
      orderDate: "21-Nov-2024",
      passedDate: "21-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 4,
      orderId: "ICG1458756",
      paymentMethod: "Cash on delivery",
      totalPrice: 14.00,
      driverLocation: "Unknown",
      customerLocation: "Unknown",
      orderDate: "21-Nov-2024",
      passedDate: "21-Nov-2024",
      status: "Delivered",
    ),
    const OrderModel(
      id: 5,
      orderId: "DCG1458756",
      paymentMethod: "Cash on delivery",
      totalPrice: 20.00,
      driverLocation: "Unknown",
      customerLocation: "Unknown",
      orderDate: "21-Nov-2024",
      passedDate: "21-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 6,
      orderId: "UCG1458756",
      paymentMethod: "Online",
      totalPrice: 20.00,
      driverLocation: "Unknown",
      customerLocation: "Unknown",
      orderDate: "20-Nov-2024",
      passedDate: "20-Nov-2024",
      status: "Rejected",
    ),
    const OrderModel(
      id: 7,
      orderId: "ICG1458756",
      paymentMethod: "Online",
      totalPrice: 54.00,
      driverLocation: "Unknown",
      customerLocation: "Unknown",
      orderDate: "19-Nov-2024",
      passedDate: "19-Nov-2024",
      status: "Delivered",
    ),
  ];

  late final rejectedOrders =
      allOrders.where((order) => order.status == "Rejected").toList();

  late final pendingOrders =
      allOrders.where((order) => order.status == "Pending").toList();

  late final deliveredOrders =
      allOrders.where((order) => order.status == "Delivered").toList();

  Future<void> getOrders(String type) async {
    emit(HistoryLoading());
    try {
      List<OrderModel> orders;
      switch (type) {
        case "all":
          orders = allOrders;
        case "rejected":
          orders = rejectedOrders;
        case "pending":
          orders = pendingOrders;
        case "delivered":
          orders = deliveredOrders;
        default:
          orders = allOrders;
      }
      final todayOrders = orders
          .where((order) => Utils.checkIsDateToday(order.orderDate))
          .toList();
      final otherOrders = orders
          .where((order) => !Utils.checkIsDateToday(order.orderDate))
          .toList();

      final List<HistoryModel> historyModels = [
        HistoryModel(title: "today", orders: todayOrders),
        HistoryModel(title: "other", orders: otherOrders),
      ];

      // TODO implement comment and remove duration
      await Future.delayed(const Duration(seconds: 2));
      //final orders = await historyService.getOrders(type);
      if (isClosed) return;

      if (todayOrders.isEmpty && otherOrders.isEmpty) {
        emit(HistoryEmpty("no_orders".tr()));
      } else {
        emit(HistorySuccess(historyModels));
      }
    } catch (e) {
      emit(HistoryFail(e.toString()));
    }
  }
}

@immutable
class HistoryModel {
  const HistoryModel({
    required this.title,
    required this.orders,
  });
  final String title;
  final List<OrderModel> orders;
}
