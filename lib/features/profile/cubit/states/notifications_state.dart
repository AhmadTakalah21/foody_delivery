part of '../profile_cubit.dart';

class NotificationsState extends ProfileState{}

final class NotificationsInitial extends NotificationsState {}

final class NotificationsLoading extends NotificationsState {}

final class NotificationsSuccess extends NotificationsState {
  final List<NotificationModel> notifications;

  NotificationsSuccess(this.notifications);
}

final class NotificationsEmpty extends NotificationsState {
  final String message;

  NotificationsEmpty(this.message);
}

final class NotificationsFail extends NotificationsState {
  final String error;

  NotificationsFail(this.error);
}
