import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:http/http.dart';

class CityMultiSelectionDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged; // Return selected city IDs
  final List<String> selectedCityIds; // Multiple selected city IDs
  final String placeholderText;
  final String? stateId;
  final List<String> stateIds;
  final bool canweshowany;

  const CityMultiSelectionDropDown({
    super.key,
    required this.onChanged,
    required this.selectedCityIds,
    required this.placeholderText,
    this.stateId,
    required this.stateIds,
    this.canweshowany = true,
  });

  @override
  State<CityMultiSelectionDropDown> createState() =>
      _CityMultiSelectionDropDownState();
}

class _CityMultiSelectionDropDownState
    extends State<CityMultiSelectionDropDown> {
  final ApiService apiService = ApiService();
  List<CityModel> cityList = [];
  List<CityModel> selectedCities = []; // Track selected cities
  Future<void> getCityList() async {
    try {
      EasyLoading.show();
      List<CityModel> combinedCityList = [];

      // Fetch cities for each selected state
      for (String stateId in widget.stateIds) {
        var params = {
          "state_id": stateId,
          "lang": PPSingletonClass.instance.userLanguageCode == "en"
              ? "eng"
              : "tel",
        };
        final authKey = getHmacHashInBase64FromJSON(params);

        Response baseResponse = await apiService.post(
          ApiConstants.getcity,
          {
            "type": ApiConstants.clientType,
            "Authkey": authKey,
            "params": params
          },
        );
        String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
        GetCityResponseModel successResponse =
            GetCityResponseModel.fromJson(jsonDecode(responseBody));

        if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
          List<CityModel> cities = successResponse.data ?? [];

          // Remove the city with ID '99999' if it exists
          cities.removeWhere((city) => city.cityId == '99999');

          combinedCityList.addAll(cities);
        } else {
          EasyLoading.showError(
              successResponse.errorDetails?.first.errorDescription ??
                  "API Error");
        }
      }

      EasyLoading.dismiss();

      // Update the city list
      if (mounted) {
        setState(() {
          cityList = combinedCityList;
        });
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getCityList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sync selected cities from IDs
    if (widget.selectedCityIds.isNotEmpty && cityList.isNotEmpty) {
      selectedCities = cityList
          .where((city) => widget.selectedCityIds.contains(city.cityId))
          .toList();
    }

    return (cityList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.all(6),
            child: MultiSelectDialogField<CityModel>(
              selectedItemsTextStyle: const TextStyle(color: Colors.red),
              items: cityList
                  .map((city) => MultiSelectItem<CityModel>(
                        city,
                        city.cityName ?? '',
                      ))
                  .toList(),
              initialValue: selectedCities,
              title: Text(widget.placeholderText),
              buttonIcon: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: appThemeMerunColor,
              ),
              buttonText: Text(
                widget.placeholderText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(22.0),
              ),
              searchable: true,
              onConfirm: (List<CityModel> selected) {
                setState(() {
                  selectedCities = selected;
                });
                // Pass selected city IDs to parent widget
                widget.onChanged(selected.map((city) => city.cityId!).toList());
              },
            ),
          )
        : const Center(
            child: Text(''),
          );
  }
}
