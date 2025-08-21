import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/customer_profile_api.dart';
import 'package:ezkrt/Models/customer_profile_model.dart';
import 'package:ezkrt/Models/discount_list_model.dart';
import 'package:flutter/material.dart';

part 'customer_profile_event.dart';
part 'customer_profile_state.dart';

class CustomerProfileBloc
    extends Bloc<CustomerProfileEvent, CustomerProfileState> {
  CustomerProfileApi customerProfileApi = CustomerProfileApi();
  CustomerProfileBloc() : super(CustomerProfileInitial()) {
    on<GetCustomerProfile>((event, emit) async {
      emit(CustomerProfileLoading());
      var response = await customerProfileApi.getCustomerDetails(event.context);
      if (response.status == 200 && response.error == false) {
        emit(CustomerProfileSuccess(response));
      } else {
        emit(CustomerProfileError(response.message!));
      }
    });

    on<UpdateCustomerProfile>((event, emit) async {
      var response = await customerProfileApi.updateCustomerDetails(event.body);
      if (response.status == 200 && response.error == false) {
        emit(UpdateProfileSuccess(response));
      } else {
        emit(CustomerProfileError(response.message!));
      }
    });

    on<GetDiscountList>((event, emit) async {
      var response = await customerProfileApi.getdiscountList();
      if (response.status == 200 && response.error == false) {
        emit(GetDiscountListSuccess(response));
      } else {
        emit(GetDiscountListError(response.message!));
      }
    });
  }
}
