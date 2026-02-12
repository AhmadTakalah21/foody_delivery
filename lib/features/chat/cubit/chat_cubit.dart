import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/features/chat/service/chat_service.dart';

part 'chat_state.dart';

@injectable
class ChatCubit extends Cubit<ChatState> {
  ChatCubit(this.chatService) : super(ChatInitial());
  final ChatService chatService;
}
