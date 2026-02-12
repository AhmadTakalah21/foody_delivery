part of 'history_service.dart';

@Injectable(as: HistoryService)
class HistoryServiceImp implements HistoryService {
  final dio = DioClient();

  @override
  Future<List<OrderModel>> getOrders(String status) async {
    try {
      final response = await dio.get("orders?status=$status");
      final ordersJson = response.data["data"] as List;

      return List.generate(
        ordersJson.length,
        (index) => OrderModel.fromJson(
          ordersJson[index] as Map<String, dynamic>,
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
}
