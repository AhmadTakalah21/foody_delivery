part of 'history_cubit.dart';

sealed class HistoryState {}

final class HistoryInitial extends HistoryState {}

final class HistoryLoading extends HistoryState {}

final class HistorySuccess extends HistoryState {
  final List<HistoryModel> historyModels;

  HistorySuccess(this.historyModels);
}

final class HistoryEmpty extends HistoryState {
  final String message;

  HistoryEmpty(this.message);
}

final class HistoryFail extends HistoryState {
  final String error;

  HistoryFail(this.error);
}
