import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

import 'package:pn_fl_foody_delivery/features/wallet/service/wallet_service.dart';

part 'wallet_state.dart';

@injectable
class WalletCubit extends Cubit<WalletState> {
  WalletCubit(this.walletService) : super(WalletInitial());
  final WalletService walletService;

  final List<OrderModel> todayOrders = [
    const OrderModel(
      id: 1,
      orderId: "ACG1458756",
      paymentMethod: "Cash",
      totalPrice: 32.00,
      driverLocation: "Driver A",
      customerLocation: "Customer A",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 2,
      orderId: "ABG1458756",
      paymentMethod: "Card",
      totalPrice: 12.00,
      driverLocation: "Driver B",
      customerLocation: "Customer B",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 3,
      orderId: "FCG1458756",
      paymentMethod: "Cash",
      totalPrice: 50.00,
      driverLocation: "Driver C",
      customerLocation: "Customer C",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 4,
      orderId: "KLG1458756",
      paymentMethod: "Card",
      totalPrice: 20.00,
      driverLocation: "Driver D",
      customerLocation: "Customer D",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 5,
      orderId: "PCG1458756",
      paymentMethod: "Cash",
      totalPrice: 24.00,
      driverLocation: "Driver E",
      customerLocation: "Customer E",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
  ];

  final List<OrderModel> allOrders = [
    const OrderModel(
      id: 1,
      orderId: "ACG1458756",
      paymentMethod: "Cash",
      totalPrice: 32.00,
      driverLocation: "Driver A",
      customerLocation: "Customer A",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 2,
      orderId: "ABG1458756",
      paymentMethod: "Card",
      totalPrice: 12.00,
      driverLocation: "Driver B",
      customerLocation: "Customer B",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 3,
      orderId: "FCG1458756",
      paymentMethod: "Cash",
      totalPrice: 50.00,
      driverLocation: "Driver C",
      customerLocation: "Customer C",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 4,
      orderId: "KLG1458756",
      paymentMethod: "Card",
      totalPrice: 20.00,
      driverLocation: "Driver D",
      customerLocation: "Customer D",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 5,
      orderId: "PCG1458756",
      paymentMethod: "Cash",
      totalPrice: 24.00,
      driverLocation: "Driver E",
      customerLocation: "Customer E",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 6,
      orderId: "ACG1458756",
      paymentMethod: "Cash",
      totalPrice: 32.00,
      driverLocation: "Driver A",
      customerLocation: "Customer A",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 7,
      orderId: "ABG1458756",
      paymentMethod: "Card",
      totalPrice: 12.00,
      driverLocation: "Driver B",
      customerLocation: "Customer B",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 8,
      orderId: "FCG1458756",
      paymentMethod: "Cash",
      totalPrice: 50.00,
      driverLocation: "Driver C",
      customerLocation: "Customer C",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 9,
      orderId: "KLG1458756",
      paymentMethod: "Card",
      totalPrice: 20.00,
      driverLocation: "Driver D",
      customerLocation: "Customer D",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
    const OrderModel(
      id: 10,
      orderId: "PCG1458756",
      paymentMethod: "Cash",
      totalPrice: 24.00,
      driverLocation: "Driver E",
      customerLocation: "Customer E",
      orderDate: "22-Nov-2024",
      passedDate: "22-Nov-2024",
      status: "Pending",
    ),
  ];

  Future<void> getWallet(String type) async {
    emit(WalletLoading());
    try {
      // TODO implement comment and remove duration
      await Future.delayed(const Duration(seconds: 2));
      //final orders = await walletService.getWallet(type);
      if (isClosed) return;
      
      List<OrderModel> orders;
      if (type == "today") {
        orders = todayOrders;
      } else {
        orders = allOrders;
      }
      if (orders.isEmpty) {
        emit(WalletEmpty("no_orders".tr()));
      } else {
        double totalEarnings = 0;
        for (var order in orders) {
          totalEarnings += order.totalPrice;
        }
        emit(WalletSuccess(orders, totalEarnings));
      }
    } catch (e) {
      emit(WalletFail(e.toString()));
    }
  }
}

@immutable
class OrderModel {
  const OrderModel({
    required this.id,
    required this.orderId,
    required this.paymentMethod,
    required this.totalPrice,
    required this.driverLocation,
    required this.customerLocation,
    required this.orderDate,
    required this.passedDate,
    required this.status,
  });

  final int id;
  final String orderId;
  final String paymentMethod;
  final double totalPrice;
  final String driverLocation;
  final String customerLocation;
  final String orderDate;
  final String passedDate;
  final String status;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'orderId': orderId,
      'paymentMethod': paymentMethod,
      'totalPrice': totalPrice,
      'driverLocation': driverLocation,
      'customerLocation': customerLocation,
      'orderDate': orderDate,
      'passedDate': passedDate,
      'status': status
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] as int,
      orderId: map['orderId'] as String,
      paymentMethod: map['paymentMethod'] as String,
      totalPrice: map['totalPrice'] as double,
      driverLocation: map['driverLocation'] as String,
      customerLocation: map['customerLocation'] as String,
      orderDate: map['orderDate'] as String,
      passedDate: map['passedDate'] as String,
      status: map['status'] as String,
    );
  }

  @override
  String toString() => json.encode(toJson());

  factory OrderModel.fromString(String source) =>
      OrderModel.fromJson(json.decode(source) as Map<String, dynamic>);
}
