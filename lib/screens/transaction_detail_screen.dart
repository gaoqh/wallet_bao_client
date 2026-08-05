import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../theme/app_theme.dart';

class TransactionDetailScreen extends StatelessWidget {
  final Transaction transaction;

  const TransactionDetailScreen({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('交易详情'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildAmountCard(),
            const SizedBox(height: 16),
            _buildDetailSection(),
            const SizedBox(height: 16),
            _buildTypeBadge(),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            transaction.typeLabel,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transaction.isIncome ? '+' : '-',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: transaction.color,
                ),
              ),
              Text(
                '¥${transaction.amount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: transaction.color,
                  height: 1.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: transaction.isIncome
                  ? AppTheme.incomeColor.withOpacity(0.1)
                  : AppTheme.expenseColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  transaction.icon,
                  size: 16,
                  color: transaction.color,
                ),
                const SizedBox(width: 6),
                Text(
                  transaction.status,
                  style: TextStyle(
                    color: transaction.color,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildDetailRow('交易类型', transaction.typeLabel),
          _buildDetailRow('交易描述', transaction.description),
          _buildDetailRow('交易金额', '¥${transaction.amount.toStringAsFixed(2)}'),
          _buildDetailRow('交易时间', transaction.formattedDate),
          if (transaction.counterparty != null && transaction.counterparty!.isNotEmpty)
            _buildDetailRow('对方信息', transaction.counterparty!),
          if (transaction.bankName != null && transaction.bankName!.isNotEmpty)
            _buildDetailRow('关联银行卡', transaction.bankName!),
          if (transaction.note != null && transaction.note!.isNotEmpty)
            _buildDetailRow('备注', transaction.note!),
          _buildDetailRow('交易状态', transaction.status),
          _buildDetailRow('交易单号', transaction.id),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeBadge() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '温馨提示',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _getTipText(),
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  String _getTipText() {
    switch (transaction.type) {
      case TransactionType.deposit:
        return '充值资金通常2小时内到账，具体时间以银行处理为准。如有问题请联系客服。';
      case TransactionType.withdraw:
        return '提现资金通常2小时内到账，单笔最高提现限额 ¥50,000。如有问题请联系客服。';
      case TransactionType.transferOut:
        return '转账成功后资金将立即扣除。请在转账前确认收款人信息无误。';
      case TransactionType.transferIn:
        return '收到的转账资金将实时到账，可立即用于消费或提现。';
    }
  }
}