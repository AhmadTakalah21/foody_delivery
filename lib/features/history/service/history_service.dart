import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart';
import 'package:pn_fl_foody_delivery/global/dio/dio_client.dart';

part 'history_service_imp.dart';

abstract class HistoryService {
  Future<List<OrderModel>> getOrders(String status);
}
