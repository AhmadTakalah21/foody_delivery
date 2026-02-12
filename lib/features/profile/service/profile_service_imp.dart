part of 'profile_service.dart';

@Injectable(as: ProfileService)
class ProfileServiceImp implements ProfileService {
  final dio = DioClient();

  // TODO : edit api url

  @override
  Future<void> editProfile(
    EditProfileModel editProfileModel, {
    required XFile? image,
  }) async {
    try {
      final map = editProfileModel.toJson();
      if (image != null) {
        map['image'] = await MultipartFile.fromFile(
          image.path,
          filename: image.name,
        );
      }

      await dio.post("edit_profile", data: FormData.fromMap(map));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> askForHelp(AskHelpModel askHelpModel) async {
    try {
      await dio.post(
        "help_and_support",
        data: FormData.fromMap(
          askHelpModel.toJson(),
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

   @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await dio.get("notifications");
      final notificationsJson = response.data["data"] as List;

      return List.generate(
        notificationsJson.length,
        (index) => NotificationModel.fromJson(
          notificationsJson[index] as Map<String, dynamic>,
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
}
