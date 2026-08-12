import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.titleText,
    this.maxlines,
    this.validator,
    this.maxLength,
  });

  final TextEditingController controller;
  final titleText;
  final int? maxlines;
  final int? maxLength;

  final String hintText;
  final Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$titleText",
          style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 16),
        ),
        SizedBox(height: 8),

        TextFormField(
          maxLength: maxLength,
          maxLines: maxlines,
          controller: controller,

          validator: validator != null
              ? (String? value) => validator!(value)
              : null,
          style: Theme.of(context).textTheme.labelMedium,
          decoration: InputDecoration(

            hintText: hintText,
errorStyle: Theme.of(context).textTheme.displaySmall
          ),

        ),
      ],
    );
  }
}
