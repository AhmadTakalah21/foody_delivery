import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_delivery/features/profile/model/ask_help_model/ask_help_model.dart';
import 'package:pn_fl_foody_delivery/features/profile/model/edit_profile_model/edit_profile_model.dart';
import 'package:pn_fl_foody_delivery/features/profile/service/profile_service.dart';

part 'states/edit_profile_state.dart';
part 'states/ask_for_help_state.dart';
part 'states/notifications_state.dart';
part 'states/profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this.profileService) : super(ProfileInitial());
  final ProfileService profileService;

  final List<NotificationModel> newNotifications = List.generate(
    3,
    (index) => NotificationModel(
      id: index + 1,
      title: "Your Food has ben Delivered",
      message: "Hurrey! Your Food has been delivered.Enjoy your Food.",
      isFoodNotification: false,
    ),
  );

  final List<NotificationModel> oldNotifications = List.generate(
    4,
    (index) => NotificationModel(
      id: index + 1,
      title: "Your Food has ben Delivered",
      message: "Hurrey! Your Food has been delivered.Enjoy your Food.",
      isFoodNotification: true,
    ),
  );

  EditProfileModel editProfileModel = const EditProfileModel();
  AskHelpModel askHelpModel = const AskHelpModel();
  XFile? image;

  void setName(String name) {
    editProfileModel = editProfileModel.copyWith(name: name);
  }

  void setEmail(String email) {
    editProfileModel = editProfileModel.copyWith(email: email);
  }

  void setPhone(String phone) {
    editProfileModel = editProfileModel.copyWith(phone: phone);
  }

  Future<void> setImage(String type) async {
    if (type == "remove") {
      this.image = null;
      return;
    }
    final picker = ImagePicker();
    final source = type == "camera" ? ImageSource.camera : ImageSource.gallery;
    final image = await picker.pickImage(source: source);
    this.image = image;
  }

  void setHelpName(String name) {
    askHelpModel = askHelpModel.copyWith(name: name);
  }

  void setHelpEmail(String email) {
    askHelpModel = askHelpModel.copyWith(email: email);
  }

  void setHelpMessage(String message) {
    askHelpModel = askHelpModel.copyWith(message: message);
  }

  Future<void> editProfile() async {
    emit(EditProfileLoading());
    try {
      // TODO  remove duration
      await Future.delayed(const Duration(seconds: 2));

      await profileService.editProfile(editProfileModel, image: image);
      emit(EditProfileSuccess("profile_edited"));
    } catch (e) {
      emit(EditProfileFail(e.toString()));
    }
  }

  Future<void> askForHelp() async {
    emit(AskForHelpLoading());
    try {
      // TODO  remove duration
      await Future.delayed(const Duration(seconds: 2));

      await profileService.askForHelp(askHelpModel);
      emit(AskForHelpSuccess("report_sent"));
    } catch (e) {
      emit(AskForHelpFail(e.toString()));
    }
  }

  Future<void> getNotofications(String type) async {
    emit(NotificationsLoading());
    try {
      // TODO implement comment and remove duration
      await Future.delayed(const Duration(seconds: 2));
      //final notifications = await profileService.getNotifications();
      if (isClosed) return;
      List<NotificationModel> notifications;
      if (type == "new") {
        notifications = newNotifications;
      } else {
        notifications = oldNotifications;
      }
      if (notifications.isEmpty) {
        emit(NotificationsEmpty("no_notifications".tr()));
      } else {
        emit(NotificationsSuccess(notifications));
      }
    } catch (e) {
      emit(NotificationsFail(e.toString()));
    }
  }

  Future<void> removeNotification(int notificationId, String type) async {
    List<NotificationModel> notifications;
    if (type == "new") {
      notifications = newNotifications;
    } else {
      notifications = oldNotifications;
    }

    notifications.removeWhere(
      (notification) => notification.id == notificationId,
    );

    if (notifications.isEmpty) {
      emit(NotificationsEmpty("no_notifications".tr()));
    } else {
      emit(NotificationsSuccess(notifications));
    }
  }
}

class AddressModel {
  final int id;
  final String title;
  final String address;
  final String phoneNumber;
  AddressModel({
    required this.id,
    required this.title,
    required this.address,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'address': address,
      'phoneNumber': phoneNumber,
    };
  }

  factory AddressModel.fromJson(Map<String, dynamic> map) {
    return AddressModel(
      id: map['id'] as int,
      title: map['title'] as String,
      address: map['address'] as String,
      phoneNumber: map['phoneNumber'] as String,
    );
  }

  @override
  String toString() => json.encode(toJson());

  factory AddressModel.fromString(String source) =>
      AddressModel.fromJson(json.decode(source));
}

class NotificationModel {
  final int id;
  final String title;
  final String message;
  final bool isFoodNotification;
  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.isFoodNotification,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'message': message,
      'isFoodNotification': isFoodNotification,
    };
  }

  factory NotificationModel.fromJson(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'] as int,
      title: map['title'] as String,
      message: map['message'] as String,
      isFoodNotification: map['isFoodNotification'] as bool,
    );
  }

  @override
  String toString() => json.encode(toJson());

  factory NotificationModel.fromString(String source) =>
      NotificationModel.fromJson(json.decode(source));
}
