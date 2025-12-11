import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/sidemenu/sidemenuwidget.dart';
import 'package:http/http.dart';

class EducationsMultiSelectionDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged; // Return selected education IDs
  final List<String> selectedEducationIds; // Multiple selected IDs
  final String placeholdertext;
  final bool canweshowany;

  const EducationsMultiSelectionDropDown({
    super.key,
    required this.onChanged,
    required this.selectedEducationIds,
    required this.placeholdertext,
    this.canweshowany = true,
  });

  @override
  State<EducationsMultiSelectionDropDown> createState() =>
      _EducationsMultiSelectionDropDownState();
}

class _EducationsMultiSelectionDropDownState
    extends State<EducationsMultiSelectionDropDown> {
  final ApiService apiService = ApiService();
  List<EducationModel> educationsList = [];
  List<EducationModel> selectedEducations = []; // Track selected educations

  Future<void> getEducationsList() async {
    try {
      EasyLoading.show();
      var params = {
        "languageid": "",
        "lang": (lang == "en") ? "en" : "tel",
      };

      Response baseResponse = await apiService.post(
        ApiConstants.geteducationmaster,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetEducationsResponseModel successResponse =
          GetEducationsResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        if (!widget.canweshowany) {
          List<EducationModel> newEducationsList = successResponse.data ?? [];
          int anyIndex =
              newEducationsList.indexWhere((element) => element.eduId == '11');
          if (anyIndex >= 0) {
            newEducationsList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              educationsList = newEducationsList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              educationsList = successResponse.data ?? [];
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
      getEducationsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sync selected educations from IDs
    if (widget.selectedEducationIds.isNotEmpty && educationsList.isNotEmpty) {
      selectedEducations = educationsList
          .where((edu) => widget.selectedEducationIds.contains(edu.eduId))
          .toList();
    }

    return (educationsList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 4),
            child: MultiSelectDialogField<EducationModel>(
              items: educationsList
                  .map((edu) => MultiSelectItem<EducationModel>(
                        edu,
                        edu.eduName ?? '',
                      ))
                  .toList(),
              initialValue: selectedEducations,
              title: Text(widget.placeholdertext),
              buttonText: Text(
                widget.placeholdertext,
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
              onConfirm: (List<EducationModel> selected) {
                setState(() {
                  selectedEducations = selected;
                });
                // Pass selected education IDs to parent widget
                widget.onChanged(selected.map((edu) => edu.eduId!).toList());
              },
            ),
          )
        : const Center(
            child: Text(''),
          );
  }
}
