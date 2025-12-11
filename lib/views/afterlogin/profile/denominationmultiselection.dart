import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getreligionscastesmodels.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:http/http.dart';
import '../../../services/appsingletonclass.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class DenominationsMultiSelectionDropDown extends StatefulWidget {
  final void Function(List<String>)
      onChanged; // Return selected denomination IDs
  final String religionId;
  final List<String> selectedDenominationIds; // Multiple selected IDs
  final bool canweshowany;

  const DenominationsMultiSelectionDropDown({
    super.key,
    required this.onChanged,
    required this.religionId,
    required this.selectedDenominationIds,
    this.canweshowany = true,
  });

  @override
  State<DenominationsMultiSelectionDropDown> createState() =>
      _DenominationsMultiSelectionDropDownState();
}

class _DenominationsMultiSelectionDropDownState
    extends State<DenominationsMultiSelectionDropDown> {
  final ApiService apiService = ApiService();
  List<SubCasteModel> denominationsList = [];
  List<SubCasteModel> selectedDenominations = [];

  Future<void> getDenominationsList() async {
    try {
      EasyLoading.show();
      var params = {
        "status": widget.religionId,
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'en' ? 'en' : 'tel'
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getdenominationmaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      DenominationsResponseModel successResponse =
          DenominationsResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        if (!widget.canweshowany) {
          List<SubCasteModel> newDenominationsList = successResponse.data ?? [];
          int anyIndex = newDenominationsList
              .indexWhere((element) => element.denominationId == '36');
          if (anyIndex >= 0) {
            newDenominationsList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              denominationsList = newDenominationsList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              denominationsList = successResponse.data ?? [];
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
      getDenominationsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.selectedDenominationIds.isNotEmpty &&
        denominationsList.isNotEmpty) {
      selectedDenominations = denominationsList
          .where((denomination) => widget.selectedDenominationIds
              .contains(denomination.denominationId))
          .toList();
    }

    return (denominationsList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: MultiSelectDialogField<SubCasteModel>(
              // dialogHeight: 400,
              selectedItemsTextStyle: const TextStyle(color: Colors.red),
              items: denominationsList
                  .map((denomination) => MultiSelectItem<SubCasteModel>(
                        denomination,
                        denomination.denomination ?? '',
                      ))
                  .toList(),
              initialValue: selectedDenominations,
              title: Text(
                (widget.religionId == '3')
                    ? AppLocalizations.of(context).denomination
                    : AppLocalizations.of(context).subsect,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
              buttonText: Text(
                (widget.religionId == '3')
                    ? AppLocalizations.of(context).denomination
                    : AppLocalizations.of(context).subsect,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(22.0),
              ),
              buttonIcon: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: appThemeMerunColor,
              ),
              searchable: true,
              onConfirm: (List<SubCasteModel> selected) {
                setState(() {
                  selectedDenominations = selected;
                });
                widget.onChanged(selected
                    .map((denomination) => denomination.denominationId!)
                    .toList());
              },
            ),
          )
        : const Center(
            child: Text(''),
          );
  }
}
