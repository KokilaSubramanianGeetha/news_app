
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:news/utils/constants.dart';

/// A reusable [No Border TextField] widget with customizable properties.
///
/// This widget is designed to be used globally across the app. It allows
/// customization of the [controller], [onChanged] callback, [prefix],
/// and [labelText] to easily create consistent and styled text fields.
class TextFieldNoBorderWidget extends StatelessWidget {
  /// Creates a [TextFieldNoBorderWidget] with the specified parameters.
  ///
  /// The [controller] is used to manage the text field's input, [onChanged]
  /// is the callback that will be triggered when the text changes, [prefix]
  /// is displayed as a prefix widget in the text field, and [labelText] is
  /// the text displayed as the label.
  TextFieldNoBorderWidget({
    required this.controller, required this.onChanged, required this.prefix,
    required this.labelText, super.key,
    this.height = 50,
    FocusNode?focusNode,
    this.fieldColor = Colors.white,
    this.textInputType = TextInputType.text,

  }): focusNode = focusNode ?? FocusNode();

  /// Color of the text field
  final Color fieldColor;


  /// The controller that manages the text field's input.
  final TextEditingController controller;

  /// The text displayed as the label for the text field.
  final String labelText;

  /// focus node for cursor focus
  final FocusNode focusNode;

  /// Key Board Type
  final TextInputType textInputType;


  /// The callback triggered when the text in the field changes.
  final Function(String) onChanged;

  /// The widget displayed as the prefix in the text field.
  final Widget prefix;

  /// height of keyboard
  final double height;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextField(
        key: key,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.allow(
            RegExp(r'^[a-zA-Z0-9. ]*$'), // Allows letters,
            // numbers, dot, and space
          ),
        ],
        focusNode: focusNode,
        style: TextStyle(
            color:blackColor),
        cursorColor: darkGrey,
        cursorWidth: 1,
        onChanged: onChanged,
        controller: controller,
        keyboardType: textInputType,
        decoration: InputDecoration(
          prefixIcon: prefix,
          prefixIconConstraints:const BoxConstraints(
            minWidth: 30,
            minHeight: 30,
            maxWidth: 30, // Optional
            maxHeight: 30, // Optional
          ),
          suffixIcon: Icon(Icons.tune_rounded,
          color: darkGrey,),
          contentPadding: const EdgeInsets.all(5),
          // Adjust padding for height reduction
          hintText: labelText,
          filled: true,
          fillColor: fieldColor,
          hintStyle:TextStyle(color: darkGrey,
              fontSize: 16,fontWeight: FontWeight.w400),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.transparent),
            // Set border color to grey
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.transparent),
            // Set enabled border color
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.transparent),
            // Set focused border color
          ),
          isDense: true, // Reduce the height of the TextField
        ),
      ),
    );
  }
}
