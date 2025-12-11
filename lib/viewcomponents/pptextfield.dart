import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/extensions.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

enum PPFormTextFieldType {
  username,
  password,
  confirmpassword,
  email,
  name,
  lastname,
  mobilenumber,
  dateofbirth,
  address,
  street,
  city,
  custom,
  eventpassword,
}

class PPFormTextfield extends StatelessWidget {
  final PPFormTextFieldType type;
  final TextEditingController controller;
  final Widget? suffixIcon;
  final Widget? icon;
  final bool obscureText;
  final bool expands;
  final String hintText;
  final String password;
  final String errorMessage;
  final bool isReadOnly;
  final int? maxLength;
  final int? maxLines;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final void Function()? onEditingComplete;
  final void Function(String)? onFieldSubmitted;
  final void Function(String?)? onSaved;
  final bool isOptionalField;
  final InputBorder enableBorder;
  final InputBorder focusedBorder;
  const PPFormTextfield({
    super.key,
    required this.type,
    required this.controller,
    this.hintText = '',
    this.password = '',
    this.obscureText = false,
    this.isReadOnly = false,
    this.expands = false,
    this.maxLength,
    this.maxLines = 1,
    this.keyboardType,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.onSaved,
    this.suffixIcon,
    this.icon,
    this.errorMessage = '*****',
    this.enableBorder = const UnderlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey,
      ),
    ),
    this.focusedBorder = const UnderlineInputBorder(
      borderSide: BorderSide(
        color: Color.fromARGB(
          255,
          144,
          12,
          61,
        ),
      ),
    ),
    this.isOptionalField = false,
  });
  @override
  Widget build(BuildContext context) {
    AutovalidateMode? autovalidateMode = AutovalidateMode.onUserInteraction;
    String? textFieldLabel;
    String? Function(String?)? baseValidator = ((value) {
      if (value == null || value.isEmpty) {
        return errorMessage;
      }
      return null;
    });
    List<TextInputFormatter>? inputFormatters;
    switch (type) {
      case PPFormTextFieldType.custom:
        textFieldLabel = hintText.isEmpty
            ? AppLocalizations.of(context).pleaseprovidevaliddata
            : hintText;
        break;
      case PPFormTextFieldType.name:
        textFieldLabel =
            hintText.isEmpty ? AppLocalizations.of(context).name : hintText;
        inputFormatters = [
          FilteringTextInputFormatter.allow(
            RegExp(r"[a-zA-Z ]"),
          ),
        ];
        baseValidator = ((value) {
          if (value == null || value.isEmpty) {
            return errorMessage;
          }
          return null;
        });
        break;
      //Event user password we r not giving any validation of that
      case PPFormTextFieldType.eventpassword:
        textFieldLabel =
            hintText.isEmpty ? AppLocalizations.of(context).name : hintText;
        // inputFormatters = [
        //   FilteringTextInputFormatter.allow(
        //     RegExp(r"[a-zA-Z ]"),
        //   ),
        // ];
        baseValidator = ((value) {
          if (value == null || value.isEmpty) {
            return errorMessage;
          }
          return null;
        });
        break;

      case PPFormTextFieldType.password:
        textFieldLabel = hintText;
        baseValidator = ((value) {
          if (value == null || value.isEmpty) {
            return errorMessage;
          } else if (!value.isValidPassword) {
            return AppLocalizations.of(context).pleaseprovidevaliddata;
          }
          return null;
        });
        break;

      case PPFormTextFieldType.confirmpassword:
        textFieldLabel = hintText;
        baseValidator = ((value) {
          if (value == null || value.isEmpty) {
            return errorMessage;
          } else if (value != password) {
            debugPrint(
              'Reentered Password $value Password is $password',
            );
            return AppLocalizations.of(context).passworddidnotmatch;
          }
          return null;
        });
        break;

      case PPFormTextFieldType.mobilenumber:
        textFieldLabel = hintText.isNotEmpty
            ? hintText
            : AppLocalizations.of(context).mobilenumber;
        inputFormatters = [
          FilteringTextInputFormatter.allow(
            RegExp(r"[0-9]"),
          ),
        ];
        baseValidator = ((value) {
          if (value == null || value.isEmpty) {
            return errorMessage;
          } else if (!value.isValidPhone) {
            return AppLocalizations.of(context).pleaseprovidevaliddata;
          }
          return null;
        });
        break;

      case PPFormTextFieldType.email:
        textFieldLabel = AppLocalizations.of(context).emailid;
        baseValidator = ((value) {
          if (value == null || value.isEmpty) {
            return errorMessage;
          } else if (!value.isValidEmail) {
            return AppLocalizations.of(context).pleaseprovidevaliddata;
          }
          return null;
        });
        break;

      default:
    }
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 6.0,
        vertical: 4.0,
      ),
      child: TextFormField(
        readOnly: isReadOnly,
        obscureText: obscureText,
        autovalidateMode: autovalidateMode,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        maxLength: maxLength,
        maxLines: maxLines,
        onTap: onTap,
        onEditingComplete: onEditingComplete,
        onFieldSubmitted: onFieldSubmitted,
        keyboardType: keyboardType,
        onSaved: onSaved,
        expands: expands,
        decoration: InputDecoration(
          enabledBorder: enableBorder,
          focusedBorder: focusedBorder,
          icon: icon,
          suffixIcon: suffixIcon,
          label: Text(textFieldLabel ?? ''),
          contentPadding: const EdgeInsets.all(4),
        ),
        validator: isOptionalField ? null : baseValidator,
        controller: controller,
      ),
    );
  }
}
