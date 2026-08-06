import 'package:flutter/material.dart';

/// 银行卡数据模型
///
/// 描述一张绑定的银行卡信息，包括：
/// - 基本信息：开户行、卡号、持卡人、有效期、CVV
/// - UI 相关：掩码卡号、银行主题色、银行图标
///
/// 支持序列化/反序列化以便于持久化存储。
class BankCard {
  /// 银行卡唯一标识（如 card_1728000000000）
  final String id;

  /// 开户行名称（如"中国银行"）
  final String bankName;

  /// 完整卡号（如 "6217001234567890"）
  final String cardNumber;

  /// 持卡人姓名
  final String holderName;

  /// 有效期（格式 MM/YY，如 "12/28"）
  final String expiryDate;

  /// CVV 码（3位数字）
  final String cvv;

  /// 卡类型：储蓄卡 / 信用卡（默认储蓄卡）
  final String cardType;

  BankCard({
    required this.id,
    required this.bankName,
    required this.cardNumber,
    required this.holderName,
    required this.expiryDate,
    required this.cvv,
    this.cardType = '储蓄卡',
  });

  // —— 便捷属性 ——

  /// 掩码卡号（如 "********7890"），用于隐私展示
  String get maskedNumber {
    if (cardNumber.length < 4) return cardNumber;
    return '*' * (cardNumber.length - 4) + cardNumber.substring(cardNumber.length - 4);
  }

  /// 卡号后四位（如 "7890"），用于快速识别
  String get lastFourDigits {
    if (cardNumber.length < 4) return cardNumber;
    return cardNumber.substring(cardNumber.length - 4);
  }

  /// 格式化卡号（每4位一组，如 "6217 0012 3456 7890"）
  String get formattedNumber {
    final cleaned = cardNumber.replaceAll(' ', '');
    final buffer = StringBuffer();
    for (int i = 0; i < cleaned.length; i++) {
      buffer.write(cleaned[i]);
      if ((i + 1) % 4 == 0 && i + 1 < cleaned.length) {
        buffer.write(' ');
      }
    }
    return buffer.toString();
  }

  /// 银行对应的主题色（用于卡片背景/图标着色）
  Color get cardColor {
    switch (bankName) {
      case '中国银行':
      case 'Bank of China':
        return const Color(0xFFB71C1C);
      case '工商银行':
      case 'ICBC':
        return const Color(0xFF1B5E20);
      case '建设银行':
      case 'China Construction Bank':
        return const Color(0xFF0D47A1);
      case '招商银行':
      case 'China Merchants Bank':
        return const Color(0xFFFF6F00);
      case '交通银行':
      case 'Bank of Communications':
        return const Color(0xFF4527A0);
      default:
        return const Color(0xFF37474F);
    }
  }

  /// 银行对应的图标
  IconData get bankIcon {
    switch (bankName) {
      case '中国银行':
      case 'Bank of China':
        return Icons.account_balance;
      case '工商银行':
      case 'ICBC':
        return Icons.account_balance_wallet;
      case '建设银行':
      case 'China Construction Bank':
        return Icons.home_work;
      case '招商银行':
      case 'China Merchants Bank':
        return Icons.business_center;
      case '交通银行':
      case 'Bank of Communications':
        return Icons.store;
      default:
        return Icons.credit_card;
    }
  }

  // —— 工具方法 ——

  /// 创建副本，可选择性覆盖部分字段
  BankCard copyWith({
    String? id,
    String? bankName,
    String? cardNumber,
    String? holderName,
    String? expiryDate,
    String? cvv,
    String? cardType,
  }) {
    return BankCard(
      id: id ?? this.id,
      bankName: bankName ?? this.bankName,
      cardNumber: cardNumber ?? this.cardNumber,
      holderName: holderName ?? this.holderName,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      cardType: cardType ?? this.cardType,
    );
  }

  /// 序列化为 Map（用于持久化存储）
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bankName': bankName,
      'cardNumber': cardNumber,
      'holderName': holderName,
      'expiryDate': expiryDate,
      'cvv': cvv,
      'cardType': cardType,
    };
  }

  /// 从 Map 反序列化（用于从存储恢复）
  factory BankCard.fromMap(Map<String, dynamic> map) {
    return BankCard(
      id: map['id'] as String,
      bankName: map['bankName'] as String,
      cardNumber: map['cardNumber'] as String,
      holderName: map['holderName'] as String,
      expiryDate: map['expiryDate'] as String,
      cvv: map['cvv'] as String,
      cardType: map['cardType'] as String? ?? '储蓄卡',
    );
  }
}