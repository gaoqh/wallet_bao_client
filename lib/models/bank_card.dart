import 'package:flutter/material.dart';

class BankCard {
  final String id;
  final String bankName;
  final String cardNumber;
  final String holderName;
  final String expiryDate;
  final String cvv;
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

  String get maskedNumber {
    if (cardNumber.length < 4) return cardNumber;
    return '*' * (cardNumber.length - 4) + cardNumber.substring(cardNumber.length - 4);
  }

  String get lastFourDigits {
    if (cardNumber.length < 4) return cardNumber;
    return cardNumber.substring(cardNumber.length - 4);
  }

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

  Color get cardColor {
    switch (bankName) {
      case '中国银行':
        return const Color(0xFFB71C1C);
      case '工商银行':
        return const Color(0xFF1B5E20);
      case '建设银行':
        return const Color(0xFF0D47A1);
      case '招商银行':
        return const Color(0xFFFF6F00);
      case '交通银行':
        return const Color(0xFF4527A0);
      default:
        return const Color(0xFF37474F);
    }
  }

  IconData get bankIcon {
    switch (bankName) {
      case '中国银行':
        return Icons.account_balance;
      case '工商银行':
        return Icons.account_balance_wallet;
      case '建设银行':
        return Icons.home_work;
      case '招商银行':
        return Icons.business_center;
      case '交通银行':
        return Icons.store;
      default:
        return Icons.credit_card;
    }
  }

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