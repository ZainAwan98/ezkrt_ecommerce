import 'package:equatable/equatable.dart';

abstract class SellerEvent extends Equatable {}

class GetSellerEvent extends SellerEvent {
  String idSeller;
  String method;
  GetSellerEvent({required this.idSeller, required this.method});
  @override
  List<Object> get props => [];
}
