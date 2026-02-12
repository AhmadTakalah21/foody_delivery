import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import 'package:pn_fl_foody_delivery/features/orderDetail/service/order_details_service.dart';

part 'order_details_state.dart';

@injectable
class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit(this.orderDetailsService) : super(OrderDetailsInitial());
  final OrderDetailsService orderDetailsService;

  late final orderDetails = OrderDetailsModel(
    id: 1,
    orderId: "ACG1458756",
    items: items,
    deliveryPrice: 2.00,
    totalPrice: 96.00,
    driverLocation: "Great Western, Mcc Lane, Fort",
    customerLocation: "48, Hunters Road, Vepery",
    customerName: "Samantha John",
    customerPhone: "(+91) 1235487965",
    paymentMethod: "Online",
  );

  final List<OrderItemModel> items = [
    const OrderItemModel(name: "Classic Cheese Burger", price: 32.00),
    const OrderItemModel(name: "Chatni Sandwich", price: 12.00),
    const OrderItemModel(name: "Margherita Pizza", price: 50.00),
  ];

  Future<void> getOrderDetails(int orderId) async {
    emit(OrderDetailsLoading());
    try {
      // TODO implement comment and remove duration
      await Future.delayed(const Duration(seconds: 2));
      //final orderDetails = await orderDetailsService.getOrderDetails(orderId);
      emit(OrderDetailsSuccess(orderDetails));
    } catch (e) {
      emit(OrderDetailsFail(e.toString()));
    }
  }
}

@immutable
class OrderDetailsModel {
  const OrderDetailsModel({
    required this.id,
    required this.orderId,
    required this.items,
    required this.deliveryPrice,
    required this.totalPrice,
    required this.driverLocation,
    required this.customerLocation,
    required this.customerName,
    required this.customerPhone,
    required this.paymentMethod,
  });

  final int id;
  final String orderId;
  final List<OrderItemModel> items;
  final double deliveryPrice;
  final double totalPrice;
  final String driverLocation;
  final String customerLocation;
  final String customerName;
  final String customerPhone;
  final String paymentMethod;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'orderId': orderId,
      'items': items.map((item) => item.toJson()).toList(),
      'totalPrice': totalPrice,
      'deliveryPrice': deliveryPrice,
      'driverLocation': driverLocation,
      'customerLocation': customerLocation,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'paymentMethod': paymentMethod,
    };
  }

  factory OrderDetailsModel.fromJson(Map<String, dynamic> map) {
    final items = map['items'] as List;
    return OrderDetailsModel(
      id: map['id'] as int,
      orderId: map['orderId'] as String,
      items: List.generate(
        items.length,
        (index) => OrderItemModel.fromJson(
          items[index] as Map<String, dynamic>,
        ),
      ),
      deliveryPrice: map['deliveryPrice'] as double,
      totalPrice: map['totalPrice'] as double,
      driverLocation: map['driverLocation'] as String,
      customerLocation: map['customerLocation'] as String,
      customerName: map['customerName'] as String,
      customerPhone: map['customerPhone'] as String,
      paymentMethod: map['paymentMethod'] as String,
    );
  }

  @override
  String toString() => json.encode(toJson());

  factory OrderDetailsModel.fromString(String source) =>
      OrderDetailsModel.fromJson(json.decode(source) as Map<String, dynamic>);
}

@immutable
class OrderItemModel {
  const OrderItemModel({
    required this.name,
    required this.price,
  });
  final String name;
  final double price;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'price': price,
    };
  }

  factory OrderItemModel.fromJson(Map<String, dynamic> map) {
    return OrderItemModel(
      name: map['name'] as String,
      price: map['price'] as double,
    );
  }

  @override
  String toString() => json.encode(toJson());

  factory OrderItemModel.fromString(String source) =>
      OrderItemModel.fromJson(json.decode(source) as Map<String, dynamic>);
}
