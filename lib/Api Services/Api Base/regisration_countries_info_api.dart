import 'dart:developer';

import 'package:ezkrt/Api%20Services/Api%20Response/home_page_call.dart';
import 'package:ezkrt/Models/countries_response_model.dart';
import 'package:ezkrt/Models/emirates_response_model.dart';
import 'package:ezkrt/Models/regions_resonse_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../Api Header/api_header.dart';
import '../api_urls.dart';

class RegistrationCountries {
  CountriesResponseModel countriesResponseModel = CountriesResponseModel();
  EmiratesResponseModel emiratesResponseModel = EmiratesResponseModel();
  RegionsResponseModel regionsResponseModel = RegionsResponseModel();

  /* -------------------------------------------------------------------------- */
  /*                           COUNTRIES LIST FUNTION                           */
  /* -------------------------------------------------------------------------- */

  Future<CountriesResponseModel> getContries() async {
    var response = await http.get(
        Uri.parse(
          baseUrl + countriesEndpoint,
        ),
        headers: ApiHeaders.installationHeaders);

    countriesResponseModel =
        CountriesResponseModel.fromJson(returnResponseJson(response));
    if (response.statusCode == 200 && countriesResponseModel.error == false) {
      return returnResponseJson(response);
    } else {}
    return countriesResponseModel;
  }

/* -------------------------------------------------------------------------- */
/*                         GET EMIRATES LIST FUNCTION                         */
/* -------------------------------------------------------------------------- */

  Future<EmiratesResponseModel> getEmirates() async {
    log(
      baseUrl + emiratesEndpoint,
    );
    try {
      var response = await http.get(
          Uri.parse(
            baseUrl + emiratesEndpoint,
          ),
          headers: ApiHeaders.apiHeaders);

      if (response.statusCode == 200) {
        emiratesResponseModel =
            EmiratesResponseModel.fromJson(returnResponseJson(response));
        return emiratesResponseModel;
      } else {}
    } catch (e) {
      if (kDebugMode) {
        log("APi Level Error: $e");
      }
    }
    return emiratesResponseModel;
  }

/* -------------------------------------------------------------------------- */
/*                          GET REGIONS LIST FUNCTION                         */
/* -------------------------------------------------------------------------- */

  Future<RegionsResponseModel> getRegions(String emirateId) async {
    try {
      var response = await http.get(
          Uri.parse(
            baseUrl + regionsEndpoint + emirateId,
          ),
          headers: ApiHeaders.apiHeaders);
      if (kDebugMode) {
        log(response.statusCode.toString());
      }
      if (response.statusCode == 200) {
        regionsResponseModel =
            RegionsResponseModel.fromJson(returnResponseJson(response));

        return regionsResponseModel;
      } else {
        if (kDebugMode) {
          log(response.statusCode.toString());
        }
      }
    } catch (e) {
      if (kDebugMode) {
        log("APi Level Error: $e");
      }
    }
    return regionsResponseModel;
  }
}
