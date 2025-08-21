part of 'best_seller_bloc.dart';

abstract class BestSellerEvent extends Equatable {}

class BestSellerFetchDataEvent extends BestSellerEvent {
  final String api_url_slug;
  BestSellerFetchDataEvent(this.api_url_slug);
  @override
  List<Object> get props => [];
}
