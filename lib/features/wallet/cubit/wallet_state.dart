part of 'wallet_cubit.dart';

sealed class WalletState {}

final class WalletInitial extends WalletState {}

final class WalletLoading extends WalletState {}

final class WalletSuccess extends WalletState {
  final List<OrderModel> orders;
  final double totalEarnings;

  WalletSuccess(this.orders, this.totalEarnings);
}

final class WalletEmpty extends WalletState {
  final String message;

  WalletEmpty(this.message);
}

final class WalletFail extends WalletState {
  final String error;

  WalletFail(this.error);
}
