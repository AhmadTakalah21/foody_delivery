import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/features/orderDetail/cubit/order_details_cubit.dart';
import 'package:pn_fl_foody_delivery/global/dio/dio_client.dart';

part 'order_details_service_imp.dart';

abstract class OrderDetailsService {
  Future<OrderDetailsModel> getOrderDetails(int orderId);
}
