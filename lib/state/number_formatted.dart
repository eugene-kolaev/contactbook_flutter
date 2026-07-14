import 'package:flutter/services.dart';

class NumberFormatted extends TextInputFormatter{
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {

    String text = newValue.text;

    if(newValue.selection.baseOffset == 0 && text.isEmpty){
      return newValue;
    }

    if (text.length > 10) {
      text = text.substring(0, 10);
    }

    text = '+${text.replaceAll(RegExp(r'\D'), "")}';
    return newValue.copyWith(text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}