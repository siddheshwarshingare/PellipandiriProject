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

class CountryMultiSelectionDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged; // Return selected country IDs
  final List<String> selectedCountryIds; // Multiple selected IDs
  final String placeholderText;
  final bool canweshowany;

  const CountryMultiSelectionDropDown({
    super.key,
    required this.onChanged,
    required this.selectedCountryIds,
    required this.placeholderText,
    this.canweshowany = true,
  });

  @override
  State<CountryMultiSelectionDropDown> createState() =>
      _CountryMultiSelectionDropDownState();
}

class _CountryMultiSelectionDropDownState
    extends State<CountryMultiSelectionDropDown> {
  final ApiService apiService = ApiService();
  List<CountryModel> countryList = [];
  List<CountryModel> selectedCountries = []; // Track selected countries

  Future<void> getCountryList() async {
    try {
      EasyLoading.show();
      var params = {
        "country_id": "",
        "lang": (PPSingletonClass.instance.userLanguageCode == "en")
            ? "eng"
            : "tel",
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.countrymaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetCountriesResponseModel successResponse =
          GetCountriesResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        if (!widget.canweshowany) {
          List<CountryModel> newCountryList = successResponse.data ?? [];
          int anyIndex = newCountryList
              .indexWhere((element) => element.countryId == '999');
          if (anyIndex >= 0) {
            newCountryList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              countryList = newCountryList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              countryList = successResponse.data ?? [];
            });
          }
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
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
      getCountryList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sync selected countries from IDs
    if (widget.selectedCountryIds.isNotEmpty && countryList.isNotEmpty) {
      selectedCountries = countryList
          .where((country) =>
              widget.selectedCountryIds.contains(country.countryId))
          .toList();
    }

    return (countryList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.all(6),
            child: MultiSelectDialogField<CountryModel>(
              items: countryList
                  .map((country) => MultiSelectItem<CountryModel>(
                        country,
                        country.countryName ?? '',
                      ))
                  .toList(),
              selectedItemsTextStyle: const TextStyle(color: Colors.red),
              initialValue: selectedCountries,
              title: Text(widget.placeholderText),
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
              buttonIcon: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: appThemeMerunColor,
              ),
              onConfirm: (List<CountryModel> selected) {
                setState(() {
                  selectedCountries = selected;
                });
                // Pass selected country IDs to parent widget
                widget.onChanged(
                    selected.map((country) => country.countryId!).toList());
              },
            ),
          )
        : const Center(
            child: Text(''),
          );
  }
}
