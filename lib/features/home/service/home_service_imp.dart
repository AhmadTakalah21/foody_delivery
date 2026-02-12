part of 'home_service.dart';

@Injectable(as: HomeService)
class HomeServiceImp implements HomeService {
  final DioClient dio;
  HomeServiceImp(this.dio);
}
