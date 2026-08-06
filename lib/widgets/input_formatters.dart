import 'package:flutter/services.dart';

/// 金额输入格式化器
///
/// 允许输入数字和小数点，最多两位小数。
/// 用于存款、提现、转账等金额输入场景。
class AmountInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    if (text.isEmpty) return newValue;

    // 仅允许数字和小数点
    if (!RegExp(r'^\d*\.?\d*$').hasMatch(text)) return oldValue;

    // 限制小数位为2位
    final parts = text.split('.');
    if (parts.length == 2 && parts[1].length > 2) {
      text = '${parts[0]}.${parts[1].substring(0, 2)}';
      return TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }

    if (parts.length > 2) return oldValue;

    return newValue;
  }
}

/// 卡号输入格式化器
///
/// 自动每4位数字加一个空格，最多16位。
/// 用于添加银行卡时的卡号输入场景。
class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text.replaceAll(' ', '');
    if (text.length > 16) text = text.substring(0, 16);

    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      if ((i + 1) % 4 == 0 && i + 1 < text.length) {
        buffer.write(' ');
      }
    }

    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}