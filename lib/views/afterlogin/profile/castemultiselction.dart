import 'dart:convert';
import 'package:pellipandiri/l10n/app_localizations.dart';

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

class CastesMultiSelectionDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged; // Return selected caste IDs
  final String religionId;
  final List<String> selectedCasteIds; // Multiple selected IDs
  final bool canweshowany;

  const CastesMultiSelectionDropDown({
    super.key,
    required this.onChanged,
    required this.religionId,
    required this.selectedCasteIds,
    this.canweshowany = true,
  });

  @override
  State<CastesMultiSelectionDropDown> createState() =>
      _CastesMultiSelectionDropDownState();
}

class _CastesMultiSelectionDropDownState
    extends State<CastesMultiSelectionDropDown> {
  final ApiService apiService = ApiService();
  List<CasteModel> castesList = [];
  List<CasteModel> selectedCastes = []; // Track selected castes

  Future<void> getCastesList() async {
    try {
      EasyLoading.show();
      var params = {
        "religion_id": (widget.religionId == '12') ? '12' : '1',
        "lang": (PPSingletonClass.instance.userLanguageCode == "en")
            ? "eng"
            : "tel",
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getcastemaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      CasteResponseModel successResponse = CasteResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();

      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        List<CasteModel> newCastesList = successResponse.data ?? [];

        // ✅ Always remove the caste with name or id = 'Any'
        newCastesList.removeWhere(
          (element) =>
              (element.casteId?.toLowerCase() == 'any') ||
              (element.casteName?.toLowerCase() == 'any'),
        );

        if (mounted) {
          setState(() {
            castesList = newCastesList;
          });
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
      getCastesList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sync selected castes from IDs
    if (widget.selectedCasteIds.isNotEmpty && castesList.isNotEmpty) {
      selectedCastes = castesList
          .where((caste) => widget.selectedCasteIds.contains(caste.casteId))
          .toList();
    }
    return (castesList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 4),
            child: MultiSelectDialogField<CasteModel>(
              selectedItemsTextStyle: const TextStyle(color: Colors.red),
              items: castesList
                  .map((caste) => MultiSelectItem<CasteModel>(
                        caste,
                        caste.casteName ?? '',
                      ))
                  .toList(),
              initialValue: selectedCastes,
              title: Text(AppLocalizations.of(context).caste),
              buttonText: Text(
                AppLocalizations.of(context).caste,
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
              onConfirm: (List<CasteModel> selected) {
                setState(() {
                  selectedCastes = selected;
                });
                // Pass selected caste IDs to parent widget
                widget.onChanged(
                    selected.map((caste) => caste.casteId!).toList());
              },
            ),
          )
        : const Center(
            child: Text(''),
          );
  }
}
