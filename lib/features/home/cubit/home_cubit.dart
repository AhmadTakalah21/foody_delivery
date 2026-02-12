import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:pn_fl_foody_delivery/features/home/service/home_service.dart';
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.homeService) : super(HomeInitial());
  final HomeService homeService;
  final List<OrderModel> newOrders = [
    const OrderModel(
      id: 1,
      orderId: "ACG1458756",
      paymentMethod: "Online",
      totalPrice: 32.00,
      driverLocation: "491, Sai Section, Ambernath",
      customerLocation: "491, Sai Section, Ambernath",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "New",
    ),
    const OrderModel(
      id: 2,
      orderId: "BCG1458756",
      paymentMethod: "Online",
      totalPrice: 32.00,
      driverLocation: "Jain Tower Distt Centere, Karachi",
      customerLocation: "175, Jawahar Nagar, Amizara",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "New",
    ),
    const OrderModel(
      id: 3,
      orderId: "GCG1458756",
      paymentMethod: "Online",
      totalPrice: 32.00,
      driverLocation: "48, Hunters Road, Veperyh",
      customerLocation: "Great Western, Mcc Lane, Fort",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "New",
    ),
    const OrderModel(
      id: 4,
      orderId: "DCG1458756",
      paymentMethod: "Online",
      totalPrice: 32.00,
      driverLocation: "21, 5th Cross Doble Road, Benai",
      customerLocation: "Great Western, Mcc Lane, Fort",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "New",
    ),
  ];

  final List<OrderModel> activeOrders = [
    const OrderModel(
      id: 5,
      orderId: "ACG1458756",
      paymentMethod: "Online",
      totalPrice: 32.00,
      driverLocation: "48, Hunters Road, Vepery",
      customerLocation: "Great Western, Mcc Lane, Fort",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "Active",
    ),
    const OrderModel(
      id: 6,
      orderId: "BCG1458756",
      paymentMethod: "Cash on delivery",
      totalPrice: 62.00,
      driverLocation: "175, Jawahar Nagar, Amizara",
      customerLocation: "Jain Tower Distt Centere, Karachi",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "Active",
    ),
    const OrderModel(
      id: 7,
      orderId: "CCG1428756",
      paymentMethod: "Online",
      totalPrice: 40.00,
      driverLocation: "48, Hunters Road, Veperyh",
      customerLocation: "Great Western, Mcc Lane, Fort",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "Active",
    ),
    const OrderModel(
      id: 8,
      orderId: "ACG1458756",
      paymentMethod: "Cash on Delivery",
      totalPrice: 30.00,
      driverLocation: "491, Sai Section, Ambernath",
      customerLocation: "21, 5th cross Doble Road, Ambernath",
      orderDate: "N/A",
      passedDate: "1 min ago",
      status: "Active",
    ),
  ];

  Future<void> getOrders(String type) async {
    emit(OrdersLoading());
    try {
      // TODO implement comment and remove duration
      await Future.delayed(const Duration(seconds: 2));

      if (isClosed) return;
      
      List<OrderModel> orders = [];
      if (type == "New Orders") {
        orders = newOrders;
      } else {
        orders = activeOrders;
      }
      if (orders.isEmpty) {
        emit(OrdersEmpty("no_orders"));
      } else {
        emit(OrdersSuccess(orders));
      }
    } catch (e) {
      emit(OrdersFail(e.toString()));
    }
  }
}
