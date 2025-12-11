import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';

class CommonTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final TextInputType? keyboardType;
  final int? maxLength;
  final bool isReadOnly;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final IconData? suffixIcon;
  final Color? suffixIconColor;
  final TextCapitalization textCapitalization;
  final String? labelText;
  final bool obscureText;
  final VoidCallback? onTap;
  final bool enabled;
  final int? maxLines;
  final TextInputAction? textInputAction;

  const CommonTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.keyboardType,
    this.maxLength,
    this.isReadOnly = false,
    this.onChanged,
    this.validator,
    this.suffixIcon,
    this.suffixIconColor,
    this.textCapitalization = TextCapitalization.none,
    this.labelText,
    this.obscureText = false,
    this.onTap,
    this.enabled = true,
    this.maxLines = 1,
    this.textInputAction,
  });

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    if (widget.suffixIcon == Icons.refresh) {
      _animationController.repeat();
    }
  }

  @override
  void didUpdateWidget(CommonTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.suffixIcon == Icons.refresh &&
        !_animationController.isAnimating) {
      _animationController.repeat();
    } else if (widget.suffixIcon != Icons.refresh &&
        _animationController.isAnimating) {
      _animationController.stop();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextFormField(
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        maxLength: widget.maxLength,
        readOnly: widget.isReadOnly,
        onChanged: widget.onChanged,
        validator: widget.validator,
        textCapitalization: widget.textCapitalization,
        obscureText: widget.obscureText,
        onTap: widget.onTap,
        enabled: widget.enabled,
        maxLines: widget.maxLines,
        textInputAction: widget.textInputAction,
        style: TextStyle(
          fontSize: 16,
          color: widget.enabled ? Colors.black87 : Colors.grey,
        ),
        decoration: InputDecoration(
          labelText: widget.labelText,
          hintText: widget.hintText,
          counterText: '',
          prefixIcon: Icon(
            widget.prefixIcon,
            color: widget.enabled ? appThemeMerunColor : Colors.grey,
          ),
          suffixIcon: widget.suffixIcon != null
              ? widget.suffixIcon == Icons.refresh
                  ? RotationTransition(
                      turns: _animationController,
                      child: Icon(
                        widget.suffixIcon,
                        color: widget.suffixIconColor ?? appThemeMerunColor,
                      ),
                    )
                  : Icon(
                      widget.suffixIcon,
                      color: widget.suffixIconColor ?? appThemeMerunColor,
                    )
              : null,
          border: buildEnabledBorder(),
          enabledBorder: buildEnabledBorder(),
          focusedBorder: _buildFocusedBorder(),
          disabledBorder: _buildDisabledBorder(),
          errorBorder: _buildErrorBorder(),
          focusedErrorBorder: _buildErrorBorder(),
          filled: true,
          fillColor: widget.enabled ? Colors.white : Colors.grey.shade50,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          labelStyle: TextStyle(
            color: appThemeMerunColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  OutlineInputBorder buildEnabledBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
  }

  OutlineInputBorder _buildFocusedBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: appThemeMerunColor, width: 2),
    );
  }

  OutlineInputBorder _buildDisabledBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade200),
    );
  }

  OutlineInputBorder _buildErrorBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.red.shade300, width: 1.5),
    );
  }
}
