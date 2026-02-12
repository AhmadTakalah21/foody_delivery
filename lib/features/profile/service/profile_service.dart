import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/features/profile/cubit/profile_cubit.dart';
import 'package:pn_fl_foody_delivery/features/profile/model/ask_help_model/ask_help_model.dart';
import 'package:pn_fl_foody_delivery/features/profile/model/edit_profile_model/edit_profile_model.dart';
import 'package:pn_fl_foody_delivery/global/dio/dio_client.dart';

part 'profile_service_imp.dart';

abstract class ProfileService {
  Future<void> editProfile(
    EditProfileModel editProfileModel, {
    required XFile? image,
  });

  Future<void> askForHelp(AskHelpModel askHelpModel);

  Future<List<NotificationModel>> getNotifications();
}
