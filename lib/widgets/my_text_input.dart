import 'package:flutter/material.dart';

class MyTextInput extends StatelessWidget {
  // obscureText: true,
  // enableSuggestions: false,
  // autocorrect: false,

  final bool isLimit;
  final bool focused;
  final bool showLine;
  final String label;
  final Color primaryColor;
  final TextInputType type;
  final Color secondaryColor;
  final Key? key;
  final bool? enable;
  final String? remark;
  final bool? obscureText;
  final bool? autocorrect;
  final Color? labelColor;
  final Widget? labelIcon;
  final Widget? suffixIcon;
  final String? initialValue;
  final bool? enableSuggestions;
  final EdgeInsets? inputPadding;
  final TextEditingController? controller;
  final void Function(bool) onFocusCallback;
  final void Function(String? newValue) onSavedCallback;
  final String? Function(String? value) onChangeCallback;
  final String? Function(String? value) onValidateCallback;

  MyTextInput({
    this.key,
    this.enable,
    this.remark,
    this.labelIcon,
    this.suffixIcon,
    this.controller,
    this.labelColor,
    this.obscureText,
    this.autocorrect,
    this.initialValue,
    this.inputPadding,
    this.enableSuggestions,
    this.isLimit = false,
    this.showLine = true,
    required this.type,
    required this.label,
    required this.focused,
    required this.primaryColor,
    required this.secondaryColor,
    required this.onFocusCallback,
    required this.onSavedCallback,
    required this.onChangeCallback,
    required this.onValidateCallback
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(labelIcon != null)
            labelIcon!,
          Container(

              child: Text(
                label,
                style: TextStyle(
                    fontSize: 17,
                    color: Colors.black
                  // color: labelColor ?? primaryColor
                ),
              ),
              padding: EdgeInsets.only(right: 0)
          ),

          Row(
            children: [
              Expanded(
                child: Focus(
                  onFocusChange: onFocusCallback,
                  autofocus: false,
                  canRequestFocus: false,
                  child: TextFormField(
                    key: key,
                    enabled: enable ?? true,
                    keyboardType: type,
                    inputFormatters: [
                    // isLimit==false? FilteringTextInputFormatter(RegExp("[0-9.]"), allow: true):
                    // FilteringTextInputFormatter(RegExp("[0-9.]"), allow: true),

                    ],
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: inputPadding ?? EdgeInsets.symmetric(vertical: 8.0, horizontal: 1.0),
                      errorStyle: TextStyle(height: 0),
                      isDense: true,
                    ),
                    style: TextStyle(
                      fontSize: 17,
                      color: secondaryColor,
                    ),
                    controller: controller,
                    initialValue: initialValue,
                    cursorColor: secondaryColor,
                    onSaved: onSavedCallback,
                    onChanged: onChangeCallback,
                    validator: onValidateCallback,
                    obscureText: obscureText ?? false,
                    autocorrect: autocorrect ?? true,
                    enableSuggestions: enableSuggestions ?? true,
                  ),
                ),
              ),
              if(suffixIcon != null) 
              suffixIcon!,
            ],
          ),
          if(remark != null)
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              left: 0,
              bottom: 5
            ),
            child: Text(
              '$remark',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Colors.red,
                fontSize: 12
              )
            ),
          ),
        ],
      ),
      decoration: BoxDecoration(
        // color: Colors.red,
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: showLine==true?Colors.grey:Colors.transparent
          )
        )
      )
    );
  }
}