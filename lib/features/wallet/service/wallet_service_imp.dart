part of 'wallet_service.dart';

@Injectable(as: WalletService)
class WalletServiceImp implements WalletService {
  final dio = DioClient();

  // TODO imp api url

  @override
  Future<List<OrderModel>> getWallet(String type) async {
    try {
      final response = await dio.get("wallet?type=$type");
      final walletJson = response.data["data"] as List;

      return List.generate(
        walletJson.length,
        (index) => OrderModel.fromJson(
          walletJson[index] as Map<String, dynamic>,
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
}
