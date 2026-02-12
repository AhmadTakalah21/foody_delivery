part of 'track_order_service.dart';

@Injectable(as: TrackOrderService)
class TrackOrderServiceImp implements TrackOrderService {
  final dio = DioClient();
}
