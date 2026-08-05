import 'package:flutter/material.dart';

enum TransactionType {
  deposit,
  withdraw,
  transferOut,
  transferIn,
}

class Transaction {
  final String id;
  final TransactionType type;
  final String description;
  final double amount;
  final DateTime date;
  final String status;
  final String? counterparty;
  final String? note;
  final String? bankName;

  Transaction({
    required this.id,
    required this.type,
    required this.description,
    required this.amount,
    required this.date,
    this.status = '成功',
    this.counterparty,
    this.note,
    this.bankName,
  });

  String get typeLabel {
    switch (type) {
      case TransactionType.deposit:
        return '充值';
      case TransactionType.withdraw:
        return '提现';
      case TransactionType.transferOut:
        return '转账支出';
      case TransactionType.transferIn:
        return '转账收入';
    }
  }

  bool get isIncome =>
      type == TransactionType.deposit || type == TransactionType.transferIn;

  Color get color {
    return isIncome ? const Color(0xFF00C853) : const Color(0xFFFF5252);
  }

  IconData get icon {
    switch (type) {
      case TransactionType.deposit:
        return Icons.add_circle;
      case TransactionType.withdraw:
        return Icons.remove_circle;
      case TransactionType.transferOut:
        return Icons.send;
      case TransactionType.transferIn:
        return Icons.call_received;
    }
  }

  String get formattedDate {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String get formattedDateOnly {
    return '${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  Transaction copyWith({
    String? id,
    TransactionType? type,
    String? description,
    double? amount,
    DateTime? date,
    String? status,
    String? counterparty,
    String? note,
    String? bankName,
  }) {
    return Transaction(
      id: id ?? this.id,
      type: type ?? this.type,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      status: status ?? this.status,
      counterparty: counterparty ?? this.counterparty,
      note: note ?? this.note,
      bankName: bankName ?? this.bankName,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type.name,
      'description': description,
      'amount': amount,
      'date': date.toIso8601String(),
      'status': status,
      'counterparty': counterparty,
      'note': note,
      'bankName': bankName,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] as String,
      type: TransactionType.values.firstWhere(
        (e) => e.name == map['type'],
      ),
      description: map['description'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),
      status: map['status'] as String? ?? '成功',
      counterparty: map['counterparty'] as String?,
      note: map['note'] as String?,
      bankName: map['bankName'] as String?,
    );
  }
}