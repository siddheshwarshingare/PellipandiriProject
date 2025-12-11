import 'package:flutter/material.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/getreligionscastesmodels.dart';
import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:collection/collection.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class ReligionsDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final bool canweshowany;
  final String selectedOptionId;

  const ReligionsDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    this.canweshowany = true,
  });

  @override
  State<ReligionsDropDownNew> createState() => _ReligionsDropDownNewState();
}

class _ReligionsDropDownNewState extends State<ReligionsDropDownNew> {
  List<ReligionModel> religionsList = [];
  ReligionModel? selectedOption;
  final ApiService apiService = ApiService();

  Future<void> getReligions() async {
    try {
      EasyLoading.show();
      var params = {
        "religion": "",
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'te' ? 'tel' : 'en'
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getreligionmaster,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      ReligionsResponseModel successResponse = ReligionsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        List<ReligionModel> datalist = successResponse.data ?? [];
        if (!widget.canweshowany) {
          int anyIndex =
              datalist.indexWhere((element) => element.valueId == '12');
          datalist.removeAt(anyIndex);
          if (mounted) {
            setState(() {
              religionsList = datalist;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              religionsList = datalist;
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Religions Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getReligions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedOptionId.isNotEmpty) && religionsList.isNotEmpty) {
      selectedOption = religionsList.firstWhereOrNull(
          (element) => element.valueId == widget.selectedOptionId);
    }

    return (religionsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                AppLocalizations.of(context).religion,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (ReligionModel? newValue) {
              widget.onChanged(newValue!.valueId!);
            },
            items: religionsList
                .map<DropdownMenuItem<ReligionModel>>((ReligionModel value) {
              return DropdownMenuItem<ReligionModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.labelName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

class CastesDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String religionId;
  final String selectedCasteId;
  final bool canweshowany;
  const CastesDropDownNew({
    super.key,
    required this.onChanged,
    required this.religionId,
    required this.selectedCasteId,
    this.canweshowany = true,
  });

  @override
  State<CastesDropDownNew> createState() => _CastesDropDownNewState();
}

class _CastesDropDownNewState extends State<CastesDropDownNew> {
  CasteModel? selectedCaste;
  final ApiService apiService = ApiService();
  List<CasteModel> castesList = [];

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
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        debugPrint(
            'Castes List length is ${successResponse.data?.length} ${widget.selectedCasteId}');
        if (!widget.canweshowany) {
          List<CasteModel> newcastesList = successResponse.data ?? [];
          int anyIndex =
              newcastesList.indexWhere((element) => element.casteId == 'Any');
          if (anyIndex >= 0) {
            newcastesList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              castesList = newcastesList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              castesList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Castes Dropdown Selected Caste ${widget.selectedCasteId}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getCastesList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedCasteId.isNotEmpty) && castesList.isNotEmpty) {
      selectedCaste = castesList.firstWhereOrNull(
          (element) => element.casteId == widget.selectedCasteId);
      debugPrint(
        'Selected Caste is ==> ${selectedCaste?.casteId} ${widget.selectedCasteId}',
      );
    }

    return (castesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              // vertical: 6.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(
              Radius.circular(8.0),
            ),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(8.0),
                ),
              ),
              label: Text(
                AppLocalizations.of(context).caste,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedCaste,
            onChanged: (CasteModel? newValue) {
              selectedCaste = newValue!;
              widget.onChanged(selectedCaste!.casteId!);
            },
            items: castesList
                .map<DropdownMenuItem<CasteModel>>((CasteModel value) {
              return DropdownMenuItem<CasteModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4.0,
                  ),
                  child: Text(
                    value.casteName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

class DenominationsDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String religionId;
  final String selectedSubCasteId;
  final bool canweshowany;
  const DenominationsDropDownNew({
    super.key,
    required this.onChanged,
    required this.religionId,
    required this.selectedSubCasteId,
    this.canweshowany = true,
  });

  @override
  State<DenominationsDropDownNew> createState() =>
      _DenominationsDropDownNewState();
}

class _DenominationsDropDownNewState extends State<DenominationsDropDownNew> {
  final ApiService apiService = ApiService();

  List<SubCasteModel> subCastesList = [];
  SubCasteModel? selectedOption;

  Future<void> getSubCastesList() async {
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
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<SubCasteModel> newcastesList = successResponse.data ?? [];
          int anyIndex = newcastesList
              .indexWhere((element) => element.denominationId == '36');
          if (anyIndex >= 0) {
            newcastesList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              subCastesList = newcastesList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              subCastesList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Denominations Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getSubCastesList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedSubCasteId.isNotEmpty) && subCastesList.isNotEmpty) {
      selectedOption = subCastesList.firstWhereOrNull(
          (element) => element.denominationId == widget.selectedSubCasteId);
    }

    return (subCastesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                (widget.religionId == '3')
                    ? AppLocalizations.of(context).denomination
                    : AppLocalizations.of(context).subsect,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (SubCasteModel? newValue) {
              selectedOption = newValue!;
              widget.onChanged(selectedOption!.denominationId!);
            },
            items: subCastesList
                .map<DropdownMenuItem<SubCasteModel>>((SubCasteModel value) {
              return DropdownMenuItem<SubCasteModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.denomination ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Rasi's
class RasisDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  final String hintText;
  const RasisDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    required this.hintText,
  });

  @override
  State<RasisDropDownNew> createState() => _RasisDropDownNewState();
}

class _RasisDropDownNewState extends State<RasisDropDownNew> {
  List<RasiModel> rasisList = [];
  RasiModel? selectedOption;
  final ApiService apiService = ApiService();

  Future<void> getRasis() async {
    try {
      EasyLoading.show();
      var params = {
        "rasi_id": "",
        "lang": ApiConstants.languageId,
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getrasi,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetRasiResponseModel successResponse = GetRasiResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (mounted) {
          setState(() {
            rasisList = successResponse.data ?? [];
          });
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Rasis Dropdown new');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getRasis();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedOptionId.isNotEmpty) && rasisList.isNotEmpty) {
      selectedOption = rasisList.firstWhereOrNull(
          (element) => element.raasiId == widget.selectedOptionId);
    }

    return (rasisList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (RasiModel? newValue) {
              widget.onChanged(newValue!.raasiId ?? '');
            },
            items:
                rasisList.map<DropdownMenuItem<RasiModel>>((RasiModel value) {
              return DropdownMenuItem<RasiModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.raasi ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Star's
class StarsDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  const StarsDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
  });

  @override
  State<StarsDropDownNew> createState() => _StarsDropDownNewState();
}

class _StarsDropDownNewState extends State<StarsDropDownNew> {
  List<StarModel> starsList = [];
  StarModel? selectedOption;
  final ApiService apiService = ApiService();

  Future<void> getStars() async {
    try {
      EasyLoading.show();
      var params = {
        "star_id": "",
        "lang": ApiConstants.languageId,
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getstar,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetStarsResponseModel successResponse = GetStarsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (mounted) {
          setState(() {
            starsList = successResponse.data ?? [];
          });
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Star Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getStars();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedOptionId.isNotEmpty) && starsList.isNotEmpty) {
      selectedOption = starsList.firstWhereOrNull(
          (element) => element.starId == widget.selectedOptionId);
    }

    return (starsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                AppLocalizations.of(context).star,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (StarModel? newValue) {
              widget.onChanged(newValue!.starId ?? '');
            },
            items:
                starsList.map<DropdownMenuItem<StarModel>>((StarModel value) {
              return DropdownMenuItem<StarModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.star ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}
//
class IncomeTypesMultiSelectDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged;
  final List<String> selectedOptionIds;
  final String hintText;
  final String incomeType;
  final bool canweshowany;

  const IncomeTypesMultiSelectDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOptionIds,
    required this.hintText,
    required this.incomeType,
    required this.canweshowany,
  });

  @override
  State<IncomeTypesMultiSelectDropDown> createState() =>
      _IncomeTypesMultiSelectDropDownState();
}

class _IncomeTypesMultiSelectDropDownState
    extends State<IncomeTypesMultiSelectDropDown> {
  List<IncomeTypeModel> incomeTypesList = [];
  List<IncomeTypeModel> selectedOptions = [];
  final ApiService apiService = ApiService();
@override
void didUpdateWidget(covariant IncomeTypesMultiSelectDropDown oldWidget) {
  super.didUpdateWidget(oldWidget);

  if (oldWidget.incomeType != widget.incomeType) {
    getIncomeTypeOptions(); // Refetch when currency changes
  }
}

 Future<void> getIncomeTypeOptions() async {
  try {
    EasyLoading.show();
    var params = {
      "incometype": widget.incomeType,
      "lang": (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel",
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    Response baseResponse = await apiService.post(
      ApiConstants.getincome,
      {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
    );

    String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
    GetIncomeTypesResponseModel successResponse =
        GetIncomeTypesResponseModel.fromJson(jsonDecode(responseBody));

    EasyLoading.dismiss();

    if (baseResponse.statusCode == 200 && successResponse.status == 1) {
      List<IncomeTypeModel> dataList = successResponse.data ?? [];

      if (!widget.canweshowany) {
        int anyIndex = dataList.indexWhere((e) => e.incomeId == '999');
        if (anyIndex >= 0) dataList.removeAt(anyIndex);
      }

      if (mounted) {
        setState(() {
          incomeTypesList = dataList;
          // ⚠️ Update selectedOptions only once here
          selectedOptions = incomeTypesList
              .where((item) =>
                  widget.selectedOptionIds.contains(item.incomeId ?? ''))
              .toList();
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
    WidgetsBinding.instance.addPostFrameCallback((_) => getIncomeTypeOptions());
  }

  @override
  Widget build(BuildContext context) {
    if (widget.selectedOptionIds.isNotEmpty && incomeTypesList.isNotEmpty) {
      selectedOptions = incomeTypesList
          .where((item) => widget.selectedOptionIds.contains(item.incomeId ?? ''))
          .toList();
    }

    return (incomeTypesList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.all(11),
            child: MultiSelectDialogField<IncomeTypeModel>(
              items: incomeTypesList
                  .map((e) => MultiSelectItem<IncomeTypeModel>(e, e.income ?? ''))
                  .toList(),
              initialValue: selectedOptions,
              searchable: true,
              title: Text(widget.hintText),
              buttonText: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(22.0),
              ),
              buttonIcon: Icon(Icons.keyboard_arrow_down, color: appThemeMerunColor),
              selectedItemsTextStyle: const TextStyle(color: Colors.red),
              onConfirm: (List<IncomeTypeModel> selected) {
                setState(() {
                  selectedOptions = selected;
                });
                widget.onChanged(selected.map((e) => e.incomeId!).toList());
              },
            ),
          )
        : const Center(child: Text(''));
  }
}

//Income Type's
class IncomeTypesDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  final String hintText;
  final String incomeType;
  final bool canweshowany;

  const IncomeTypesDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    required this.hintText,
    required this.incomeType,
    required this.canweshowany,
  });

  @override
  State<IncomeTypesDropDownNew> createState() => _IncomeTypesDropDownNewState();
}

class _IncomeTypesDropDownNewState extends State<IncomeTypesDropDownNew> {
  List<IncomeTypeModel> incomeTypesList = [];
  IncomeTypeModel? selectedOption;
  final ApiService apiService = ApiService();

  Future<void> getIncomeTypeOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "incometype": widget.incomeType,
        "lang":
            (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getincome,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetIncomeTypesResponseModel successResponse =
          GetIncomeTypesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          debugPrint('remove any');
          List<IncomeTypeModel> datalist = successResponse.data ?? [];
          int anyIndex = datalist.indexWhere((element) {
            return element.incomeId == '999';
          });
          if (anyIndex >= 0) {
            datalist.removeAt(anyIndex);
          }
          incomeTypesList = datalist;
          if (mounted) {
            setState(() {
              debugPrint("incomeTypesList lenght ${incomeTypesList.length}");
            });
          }
        } else {
          debugPrint('show any');
          incomeTypesList = successResponse.data ?? [];
          if (mounted) {
            setState(() {});
          }
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Income Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) => getIncomeTypeOptions());
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedOptionId.isNotEmpty) && incomeTypesList.isNotEmpty) {
      selectedOption = incomeTypesList.firstWhereOrNull((element) {
        debugPrint(
          'Current Income Selection ${widget.selectedOptionId} ${element.incomeId}',
        );
        return element.incomeId == widget.selectedOptionId;
      });
    }

    return (incomeTypesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (IncomeTypeModel? newValue) {
              widget.onChanged(
                newValue!.incomeId!,
              );
            },
            items: incomeTypesList.map<DropdownMenuItem<IncomeTypeModel>>(
                (IncomeTypeModel value) {
              return DropdownMenuItem<IncomeTypeModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.income ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Working Employee Dropdown
class WorkingEmployeeDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  final String employementStatus;
  final String hintText; 
  final bool canweshowany;
  const WorkingEmployeeDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    required this.employementStatus,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<WorkingEmployeeDropDownNew> createState() =>
      _WorkingEmployeeDropDownNewState();
}

class _WorkingEmployeeDropDownNewState
    extends State<WorkingEmployeeDropDownNew> {
  List<WorkingEmployeeModel> employeementsList = [];
  WorkingEmployeeModel? selectedOption;
  final ApiService apiService = ApiService();

  Future<void> getJobsList() async {
    try {
      EasyLoading.show();
      var params = {
        "Working": widget.employementStatus,
        "lang": (PPSingletonClass.instance.userLanguageCode == "en")
            ? "eng"
            : "tel",
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.workingemployee,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetWorkingEmployeeResponseModel successResponse =
          GetWorkingEmployeeResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        // setState(() {
        //   employeementsList = successResponse.data ?? [];
        // });
        if (!widget.canweshowany) {
          List<WorkingEmployeeModel> dataList = successResponse.data ?? [];
          int anyIndex =
              dataList.indexWhere((element) => element.occupationId == '97');
          if (anyIndex > 0) {
            dataList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              employeementsList = dataList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              employeementsList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Working Employee Dropdown New');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getJobsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedOptionId.isNotEmpty) && employeementsList.isNotEmpty) {
      selectedOption = employeementsList.firstWhereOrNull(
          (element) => element.occupationId == widget.selectedOptionId);
    }

    return (employeementsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (WorkingEmployeeModel? newValue) {
              widget.onChanged(newValue!.occupationId!);
            },
            items: employeementsList
                .map<DropdownMenuItem<WorkingEmployeeModel>>(
                    (WorkingEmployeeModel value) {
              return DropdownMenuItem<WorkingEmployeeModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.occupation ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}
class WorkingEmployeeMultiSelectDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged;
  final List<String> selectedOptionIds;
  final String? employementStatus;
  final String hintText;
  final bool canweshowany;

  const WorkingEmployeeMultiSelectDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOptionIds,
     this.employementStatus,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<WorkingEmployeeMultiSelectDropDown> createState() =>
      _WorkingEmployeeMultiSelectDropDownState();
}

class _WorkingEmployeeMultiSelectDropDownState
    extends State<WorkingEmployeeMultiSelectDropDown> {
  List<WorkingEmployeeModel> employeementsList = [];
  List<WorkingEmployeeModel> selectedOptions = [];
  final ApiService apiService = ApiService();

  Future<void> getJobsList() async {
    try {
      EasyLoading.show();
      var params = {
        "Working": widget.employementStatus,
        "lang": (PPSingletonClass.instance.userLanguageCode == "en")
            ? "eng"
            : "tel",
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.workingemployee,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetWorkingEmployeeResponseModel successResponse =
          GetWorkingEmployeeResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        List<WorkingEmployeeModel> dataList = successResponse.data ?? [];

        if (!widget.canweshowany) {
          int anyIndex = dataList.indexWhere((e) => e.occupationId == '97');
          if (anyIndex >= 0) {
            dataList.removeAt(anyIndex);
          }
        }

        if (mounted) {
          setState(() {
            employeementsList = dataList;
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
      getJobsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.selectedOptionIds.isNotEmpty &&
        employeementsList.isNotEmpty) {
      selectedOptions = employeementsList
          .where((item) =>
              widget.selectedOptionIds.contains(item.occupationId ?? ''))
          .toList();
    }

    return (employeementsList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.all(11),
            child: MultiSelectDialogField<WorkingEmployeeModel>(
              selectedItemsTextStyle: const TextStyle(color: Colors.red),
              items: employeementsList
                  .map((e) => MultiSelectItem<WorkingEmployeeModel>(
                      e, e.occupation ?? ''))
                  .toList(),
              initialValue: selectedOptions,
              title: Text(widget.hintText),
              buttonText: Text(
                widget.hintText,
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
              onConfirm: (List<WorkingEmployeeModel> selected) {
                setState(() {
                  selectedOptions = selected;
                });
                widget.onChanged(
                    selected.map((e) => e.occupationId!).toList());
              },
            ),
          )
        : const Center(child: Text(''));
  }
}

//heights Dropdown
class HeightDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  final String placeholdertext;
  const HeightDropDownNew({
    super.key,
    required this.onChanged,
    required this.placeholdertext,
    required this.selectedOptionId,
  });

  @override
  State<HeightDropDownNew> createState() => _HeightDropDownNewState();
}

class _HeightDropDownNewState extends State<HeightDropDownNew> {
  final ApiService apiService = ApiService();
  HeightModel? selectedOption;
  List<HeightModel> heightsList = [];

  Future<void> getheights() async {
    try {
      EasyLoading.show();
      var params = {
        "height_id": "",
        "lang": (PPSingletonClass.instance.userLanguageCode == "en")
            ? "eng"
            : "tel",
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.height,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetHeightsResponseModel successResponse =
          GetHeightsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (mounted) {
          setState(() {
            heightsList = successResponse.data ?? [];
          });
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Heights Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getheights();
    });
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('Selected height model is ${widget.selectedOptionId} ');
    if ((widget.selectedOptionId.isNotEmpty) && heightsList.isNotEmpty) {
      selectedOption = heightsList.firstWhereOrNull(
          (element) => element.heightid == widget.selectedOptionId);
    }

    return (heightsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 6.0,
              horizontal: 2.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.placeholdertext,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (HeightModel? newValue) {
              selectedOption = newValue;
              widget.onChanged(newValue!.heightid!);
            },
            items: heightsList
                .map<DropdownMenuItem<HeightModel>>((HeightModel value) {
              return DropdownMenuItem<HeightModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2.0,
                  ),
                  child: Text(
                    value.height ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Mother Tongue Languages Dropdown New
class MotherTongueLanguagesDropDownNew extends StatefulWidget {
  final void Function(LanguageModel) onChanged;
  final LanguageModel selectedOptionId;
  final String hintText;
  final bool isFieldOptional;
  const MotherTongueLanguagesDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    required this.hintText,
    this.isFieldOptional = false,
  });

  @override
  State<MotherTongueLanguagesDropDownNew> createState() =>
      _MotherTongueLanguagesDropDownNewState();
}

class _MotherTongueLanguagesDropDownNewState
    extends State<MotherTongueLanguagesDropDownNew> {
  LanguageModel? selectedOption;
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Mother Tongues Languages Dropdown');
  }

  @override
  Widget build(BuildContext context) {
    return (motherTongueLanguagesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: widget.isFieldOptional
                ? null
                : ((value) {
                    if (value == null) {
                      return AppLocalizations.of(context).pleaseselect;
                    }
                    return null;
                  }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (LanguageModel? newValue) {
              // setState(() {
              //   selectedOption = newValue;
              // });
              widget.onChanged(newValue!);
            },
            items: motherTongueLanguagesList
                .map<DropdownMenuItem<LanguageModel>>((LanguageModel value) {
              return DropdownMenuItem<LanguageModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.langName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Languages Dropdown
class LanguagesDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  final String hintText;
  final bool isFieldOptional;
  const LanguagesDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    required this.hintText,
    this.isFieldOptional = false,
  });

  @override
  State<LanguagesDropDownNew> createState() => _LanguagesDropDownNewState();
}

class _LanguagesDropDownNewState extends State<LanguagesDropDownNew> {
  LanguageModel? selectedOption;
  final ApiService apiService = ApiService();
  List<LanguageModel> optionsList = [];

  Future<void> getDropdownOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "languageid": "",
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'en' ? 'en' : 'tel'
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getmothertongue,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetMotherTongueResponseModel successResponse =
          GetMotherTongueResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (mounted) {
          setState(() {
            optionsList = successResponse.data ?? [];
          });
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Languages Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDropdownOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedOptionId.isNotEmpty) && optionsList.isNotEmpty) {
      selectedOption = optionsList.firstWhereOrNull(
          (element) => element.langId == widget.selectedOptionId);
    }
    return (optionsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: widget.isFieldOptional
                ? null
                : ((value) {
                    if (value == null) {
                      return AppLocalizations.of(context).pleaseselect;
                    }
                    return null;
                  }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (LanguageModel? newValue) {
              // setState(() {
              //   selectedOption = newValue;
              // });
              widget.onChanged(newValue!.langId);
            },
            items: optionsList
                .map<DropdownMenuItem<LanguageModel>>((LanguageModel value) {
              return DropdownMenuItem<LanguageModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.langName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Occupation Dropdown
class OccupationsDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  final String hintText;
  final bool canweshowany;
  const OccupationsDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<OccupationsDropDownNew> createState() => _OccupationsDropDownNewState();
}

class _OccupationsDropDownNewState extends State<OccupationsDropDownNew> {
  List<OccupationModel> optionsList = [];
  OccupationModel? selectedOption;
  final ApiService apiService = ApiService();

  Future<void> getDropdownOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "occupationid": "",
        "lang":
            (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel",
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.occupation,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetOccupationModelResponseModel successResponse =
          GetOccupationModelResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<OccupationModel> dataList = successResponse.data ?? [];
          int anyIndex =
              dataList.indexWhere((element) => element.occupationId == '107');
          if (anyIndex >= 0) {
            dataList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              optionsList = dataList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              optionsList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Occupations Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDropdownOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedOptionId.isNotEmpty) && optionsList.isNotEmpty) {
      selectedOption = optionsList.firstWhereOrNull(
          (element) => element.occupationId == widget.selectedOptionId);
    }

    return (optionsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(12.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (OccupationModel? newValue) {
              widget.onChanged(newValue!.occupationId!);
            },
            items: optionsList.map<DropdownMenuItem<OccupationModel>>(
                (OccupationModel value) {
              return DropdownMenuItem<OccupationModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2.0,
                  ),
                  child: Text(
                    value.occupation ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//City
class CitiesDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String stateId;
  final String selectedCityId;
  final String placeholdertext;
  final bool canweshowany;
  const CitiesDropDownNew({
    super.key,
    required this.onChanged,
    required this.stateId,
    required this.selectedCityId,
    required this.placeholdertext,
    required this.canweshowany,
  });

  @override
  State<CitiesDropDownNew> createState() => _CitiesDropDownNewState();
}

class _CitiesDropDownNewState extends State<CitiesDropDownNew> {
  CityModel? selectedOption;
  List<CityModel> valuesList = [];
  final ApiService apiService = ApiService();

  Future<void> getOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "state_id": widget.stateId,
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'en' ? 'eng' : 'tel'
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getcity,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetCityResponseModel successResponse = GetCityResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<CityModel> filteredList = successResponse.data ?? [];
          int anyIndex =
              filteredList.indexWhere((element) => element.cityId == '99999');
          if (anyIndex >= 0) {
            filteredList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              valuesList = filteredList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              valuesList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('City Dropdown New');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedCityId.isNotEmpty) && valuesList.isNotEmpty) {
      selectedOption = valuesList.firstWhereOrNull(
          (element) => element.cityId == widget.selectedCityId);
    }

    return (valuesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.placeholdertext,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedOption,
            onChanged: (CityModel? newValue) {
              setState(() {
                selectedOption = newValue!;
                widget.onChanged(selectedOption!.cityId ?? '');
              });
            },
            items:
                valuesList.map<DropdownMenuItem<CityModel>>((CityModel value) {
              return DropdownMenuItem<CityModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.cityName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//State
class StateDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String countryId;
  final String selectedStateId;
  final String hintText;
  final bool canweshowany;
  const StateDropDownNew({
    super.key,
    required this.onChanged,
    required this.countryId,
    required this.selectedStateId,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<StateDropDownNew> createState() => _StateDropDownNewState();
}

class _StateDropDownNewState extends State<StateDropDownNew> {
  List<StateModel> valuesList = [];
  StateModel? selectedState;
  final ApiService apiService = ApiService();

  Future<void> getOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "country_id": widget.countryId,
        "lang": (PPSingletonClass.instance.userLanguageCode == "en")
            ? "eng"
            : "tel",
        // (ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.statemaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetStatesResponseModel successResponse = GetStatesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');

        if (!widget.canweshowany) {
          List<StateModel> filteredStatesList = successResponse.data ?? [];
          int anyIndex = filteredStatesList
              .indexWhere((element) => element.stateId == '9999');
          if (anyIndex >= 0) {
            filteredStatesList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              valuesList = filteredStatesList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              valuesList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('States Dropdown New');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedStateId.isNotEmpty) && valuesList.isNotEmpty) {
      selectedState = valuesList.firstWhereOrNull(
          (element) => element.stateId == widget.selectedStateId);
    }

    return (valuesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedState,
            onChanged: (StateModel? newValue) {
              widget.onChanged(newValue!.stateId ?? '');
            },
            items: valuesList
                .map<DropdownMenuItem<StateModel>>((StateModel value) {
              return DropdownMenuItem<StateModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.stateName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Country
class CountryDropDownNew extends StatefulWidget {
  final void Function(String) onChanged;
  final String hintText;
  final String selectedCountryId;
  final bool canweshowany;
  const CountryDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedCountryId,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<CountryDropDownNew> createState() => _CountryDropDownNewState();
}

class _CountryDropDownNewState extends State<CountryDropDownNew> {
  List<CountryModel> valuesList = [];
  final ApiService apiService = ApiService();
  CountryModel? selectedCountry;
  Future<void> getOptions() async {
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
          GetCountriesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Country Dropdown New Success Response');
        if (!widget.canweshowany) {
          List<CountryModel> datalist = successResponse.data ?? [];
          int anyIndex =
              datalist.indexWhere((element) => element.countryId == '999');
          if (anyIndex >= 0) {
            datalist.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              valuesList = datalist;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              valuesList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Country Dropdown New');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedCountryId.isNotEmpty) && valuesList.isNotEmpty) {
      selectedCountry = valuesList.firstWhereOrNull(
          (element) => element.countryId == widget.selectedCountryId);
    }

    return (valuesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedCountry,
            onChanged: (CountryModel? newValue) {
              widget.onChanged(newValue!.countryId ?? '');
            },
            items: valuesList
                .map<DropdownMenuItem<CountryModel>>((CountryModel value) {
              return DropdownMenuItem<CountryModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.countryName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

class CitizenshipDropDownNew extends StatefulWidget {
  final void Function(String, String) onChanged;
  final String hintText;
  final String selectedCitizenship;
  final bool canweshowany;
  const CitizenshipDropDownNew({
    super.key,
    required this.onChanged,
    required this.selectedCitizenship,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<CitizenshipDropDownNew> createState() => _CitizenshipDropDownNewState();
}

class _CitizenshipDropDownNewState extends State<CitizenshipDropDownNew> {
  List<CountryModel> valuesList = [];
  final ApiService apiService = ApiService();
  CountryModel? selectedCountry;
  Future<void> getOptions() async {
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
          GetCountriesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<CountryModel> datalist = successResponse.data ?? [];
          int anyIndex =
              datalist.indexWhere((element) => element.countryId == '999');
          if (anyIndex >= 0) {
            datalist.removeAt(anyIndex);
          }
          valuesList = datalist;
          if (mounted) {
            setState(() {});
          }
        } else {
          valuesList = successResponse.data ?? [];
          if (mounted) {
            setState(() {});
          }
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Citizenship Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if ((widget.selectedCitizenship.isNotEmpty) && valuesList.isNotEmpty) {
      selectedCountry = valuesList.firstWhereOrNull(
          (element) => element.countryName == widget.selectedCitizenship);
    }

    return (valuesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            value: selectedCountry,
            onChanged: (CountryModel? newValue) {
              widget.onChanged(
                newValue!.countryName ?? '',
                newValue.countryId ?? '',
              );
            },
            items: valuesList
                .map<DropdownMenuItem<CountryModel>>((CountryModel value) {
              return DropdownMenuItem<CountryModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.countryName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}
