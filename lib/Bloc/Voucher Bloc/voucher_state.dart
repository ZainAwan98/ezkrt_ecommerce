// ignore_for_file: must_be_immutable

part of 'voucher_bloc.dart';

class VoucherState extends Equatable {
  const VoucherState();

  @override
  List<Object> get props => [];
}

class VoucherLoading extends VoucherState {}

class GetVoucherError extends VoucherState {
  String error;
  GetVoucherError(this.error);
  @override
  List<Object> get props => [];
}

class GetVoucherListSuccess extends VoucherState {
  VoucherListModel voucherListModel = VoucherListModel();
  GetVoucherListSuccess(this.voucherListModel);
  @override
  List<Object> get props => [];
}
