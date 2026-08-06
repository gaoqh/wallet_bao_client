import 'package:flutter/material.dart';

/// 交易类型枚举
/// 用于区分不同的交易业务场景
enum TransactionType {
  /// 充值：向账户注入资金
  deposit,

  /// 提现：从账户提取资金到银行卡
  withdraw,

  /// 转账支出：向他人转出资金
  transferOut,

  /// 转账收入：收到他人转入的资金
  transferIn,
}

/// 交易数据模型
///
/// 记录单笔交易的完整信息，包括：
/// - 交易类型、金额、时间、状态
/// - 关联的银行卡或交易对手
/// - 备注信息
///
/// 该模型用于在 Provider 与 UI 之间传递交易数据，
/// 并支持序列化/反序列化以便于持久化存储。
class Transaction {
  /// 交易唯一标识（如 tx_1728000000000）
  final String id;

  /// 交易类型
  final TransactionType type;

  /// 交易描述（如"充值成功"、"转账给李四"）
  final String description;

  /// 交易金额（单位：元）
  final double amount;

  /// 交易时间
  final DateTime date;

  /// 交易状态：成功 | 失败 | 处理中
  final String status;

  /// 交易对手（转账场景下使用，可为空）
  final String? counterparty;

  /// 交易备注（可为空）
  final String? note;

  /// 关联银行卡描述（充值/提现场景下使用，可为空）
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

  // —— 便捷属性 ——

  /// 交易类型对应的中文标签（充值/提现/转账支出/转账收入）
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

  /// 是否为收入类交易（充值 + 转账收入）
  bool get isIncome =>
      type == TransactionType.deposit || type == TransactionType.transferIn;

  /// 交易对应的主题色：收入绿色，支出红色
  Color get color {
    return isIncome ? const Color(0xFF00C853) : const Color(0xFFFF5252);
  }

  /// 交易对应的图标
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

  /// 格式化日期时间（yyyy-MM-dd HH:mm）
  String get formattedDate {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  /// 格式化日期（MM-dd）
  String get formattedDateOnly {
    return '${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // —— 工具方法 ——

  /// 创建副本，可选择性覆盖部分字段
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

  /// 序列化为 Map（用于持久化存储）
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

  /// 从 Map 反序列化（用于从存储恢复）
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