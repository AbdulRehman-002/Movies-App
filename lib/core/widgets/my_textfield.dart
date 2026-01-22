import 'package:flutter/material.dart';
import 'package:movies/core/constants/app_colors.dart';

class MyTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final TextInputType? textInputType;
  final String? Function(String?)? validator;
  final Widget? prefix;
  final Widget? suffix;
  final BoxConstraints? prefixConstraints;
  final BoxConstraints? suffixConstraints;
  final int? maxLines;
  final bool? obscure;
  final String? errorText;
  final double? borderRadius;
  final bool? enabled;
  final double? fontSize;
  final String? label;
  final int? maxLength;
  final void Function(String?)? onSaved;
  final VoidCallback? onTap;
  final bool disableBorder;
  final void Function(String?)? onChanged;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final Color? fillColor;
  final Color? focusColor;

  const MyTextField({
    super.key,
    this.controller,
    this.hintText,
    this.textInputType,
    this.obscure = false,
    this.enabled = true,
    this.validator,
    this.prefix,
    this.suffix,
    this.prefixConstraints,
    this.suffixConstraints,
    this.borderRadius = 8.0,
    this.maxLines = 1,
    this.errorText,
    this.fontSize = 14.0,
    this.label,
    this.maxLength,
    this.onSaved,
    this.onTap,
    this.disableBorder = false,
    this.onChanged,
    this.textInputAction,
    this.onFieldSubmitted,
    this.fillColor,
    this.focusColor,
  });

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  late FocusNode _focusNode;
  bool _showErrorMessage = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = _isFocused
        ? (widget.focusColor ?? AppColors.lightGreyColor)
        : (widget.fillColor ?? AppColors.surface);

    return TextFormField(
      focusNode: _focusNode,
      onChanged: (value) {
        if (!_showErrorMessage) {
          setState(() {
            _showErrorMessage = true;
          });
        }
        widget.onChanged?.call(value);
      },
      onTap: widget.onTap,
      onSaved: widget.onSaved,
      cursorColor: AppColors.primaryColor,
      enabled: widget.enabled,
      textInputAction: widget.textInputAction,
      onFieldSubmitted: widget.onFieldSubmitted,
      controller: widget.controller,
      maxLines: widget.maxLines,
      keyboardType: widget.textInputType,
      obscureText: widget.obscure!,
      obscuringCharacter: '●',
      maxLength: widget.maxLength,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: widget.fontSize,
            color: AppColors.textPrimary,
          ),
      validator: widget.validator,
      decoration: InputDecoration(
        errorText: _showErrorMessage ? widget.errorText : null,
        labelText: widget.label,
        fillColor: backgroundColor,
        filled: true,
        counter: const Offstage(),
        prefixIconConstraints: widget.prefixConstraints,
        prefixIcon: widget.prefix != null
            ? Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 12.0),
                child: widget.prefix!,
              )
            : null,
        suffixIcon: widget.suffix != null
            ? Padding(
                padding: const EdgeInsets.only(left: 12.0, right: 16.0),
                child: widget.suffix,
              )
            : null,
        suffixIconConstraints: widget.suffixConstraints,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius!),
          borderSide: BorderSide(
            color: AppColors.primaryColor,
            width: 2.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius!),
          borderSide: BorderSide(
            color: widget.disableBorder ? Colors.transparent : AppColors.border,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius!),
          borderSide: BorderSide(
            color:
                widget.disableBorder ? Colors.transparent : AppColors.disabled,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius!),
          borderSide: BorderSide(
            color: widget.disableBorder ? Colors.transparent : AppColors.border,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius!),
          borderSide: BorderSide(
            color: AppColors.error,
            width: 1.5,
          ),
        ),
        errorStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.error,
            ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 16.0,
        ),
        hintText: widget.hintText,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textTertiary,
              fontSize: widget.fontSize,
            ),
        labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              fontSize: widget.fontSize,
            ),
      ),
    );
  }
}
