import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/features/trackOrder/service/track_order_service.dart';

part 'track_order_state.dart';

@injectable
class TrackOrderCubit extends Cubit<TrackOrderState> {
  TrackOrderCubit(this.trackOrderService) : super(TrackOrderInitial());
  final TrackOrderService trackOrderService;
}
