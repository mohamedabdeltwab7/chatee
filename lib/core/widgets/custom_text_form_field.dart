import 'package:flutter/material.dart';

import '../constants/colors_manager.dart';

class CustomTextFormField extends StatefulWidget {
  CustomTextFormField({
    super.key,
    this.prefixIcon,
    this.suffixIcon,
    this.hintText,
    this.controller,
    this.validator,
    this.obSecureText = false,
    this.onSubmit,
    this.onSuffixTap,
  });

  IconData? prefixIcon;
  IconData? suffixIcon;
  String? hintText;
  TextEditingController? controller;
  String? Function(String?)? validator;
  void Function(String)? onSubmit;
  void Function()? onSuffixTap;
  bool obSecureText;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool hidden = widget.obSecureText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onFieldSubmitted: widget.onSubmit,
      validator: widget.validator,
      obscureText: hidden,
      controller: widget.controller,
      decoration: InputDecoration(
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: Colors.black, width: 1.2),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: Colors.black, width: 1.2),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: Colors.black, width: 1.2),
        ),
        prefixIcon: Icon(widget.prefixIcon, color: ColorsManager.darkGreen),
        hintText: widget.hintText,
        suffixIcon: widget.obSecureText
            ? IconButton(
                onPressed: () {
                  hidden = !hidden;
                  setState(() {});
                },
                icon: hidden
                    ? const Icon(Icons.visibility_off)
                    : const Icon(Icons.visibility),
              )
            : IconButton(
                icon: Icon(widget.suffixIcon),
                onPressed: widget.onSuffixTap,
              ),
      ),
    );
  }
}
