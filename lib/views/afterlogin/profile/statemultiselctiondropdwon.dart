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

class StateMultiSelectionDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged; // Return selected state IDs
  final List<String> selectedStateIds; // Multiple selected state IDs
  final String placeholderText;
  final bool canweshowany;
  final String countryId;

  const StateMultiSelectionDropDown({
    super.key,
    required this.onChanged,
    required this.selectedStateIds,
    required this.placeholderText,
    required this.countryId,
    this.canweshowany = true,
  });

  @override
  State<StateMultiSelectionDropDown> createState() =>
      _StateMultiSelectionDropDownState();
}

class _StateMultiSelectionDropDownState
    extends State<StateMultiSelectionDropDown> {
  final ApiService apiService = ApiService();
  List<StateModel> stateList = [];
  List<StateModel> selectedStates = []; // Track selected states

  Future<void> getStateList() async {
    try {
      EasyLoading.show();
      var params = {
        "country_id": widget.countryId,
        "lang": (PPSingletonClass.instance.userLanguageCode == "en")
            ? "eng"
            : "tel",
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.statemaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetStatesResponseModel successResponse =
          GetStatesResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        if (!widget.canweshowany) {
          List<StateModel> newStateList = successResponse.data ?? [];
          int anyIndex =
              newStateList.indexWhere((element) => element.stateId == '9999');
          if (anyIndex >= 0) {
            newStateList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              stateList = newStateList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              stateList = successResponse.data ?? [];
            });
          }
        }
      } else {
        EasyLoading.showError(
            successResponse.errorDetails?.first.errorDescription ??
                "API Error");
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
      getStateList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sync selected states from IDs
    if (widget.selectedStateIds.isNotEmpty && stateList.isNotEmpty) {
      selectedStates = stateList
          .where((state) => widget.selectedStateIds.contains(state.stateId))
          .toList();
    }

    return (stateList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.all(6),
            child: MultiSelectDialogField<StateModel>(
              items: stateList
                  .map((state) => MultiSelectItem<StateModel>(
                        state,
                        state.stateName ?? '',
                      ))
                  .toList(),
              initialValue: selectedStates,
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
              selectedItemsTextStyle: const TextStyle(color: Colors.red),
              onConfirm: (List<StateModel> selected) {
                setState(() {
                  selectedStates = selected;
                });
                // Pass selected state IDs to parent widget
                widget.onChanged(
                    selected.map((state) => state.stateId!).toList());
              },
            ),
          )
        : const Center(
            child: Text(''),
          );
  }
}
