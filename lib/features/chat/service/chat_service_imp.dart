part of 'chat_service.dart';

@Injectable(as: ChatService)
class ChatServiceImp implements ChatService {
  final dio = DioClient();
}
