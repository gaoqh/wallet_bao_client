import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context);
    final tx = transaction;
    final isIncome = tx.type == TransactionType.deposit ||
        tx.type == TransactionType.transferIn;

    final typeLabel = _getTypeLabel(tx.type, l10n);
    final statusLabel = _getStatusLabel(tx.status, l10n);
    final tip = _getTip(tx.type, l10n);
    final localizedDesc = _getLocalizedDescription(tx, l10n);
    final localizedNote = _getLocalizedNote(tx, l10n);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.transactionDetail),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Text(
                    isIncome ? '+' : '-',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isIncome
                          ? AppTheme.incomeColor
                          : AppTheme.expenseColor,
                    ),
                  ),
                  Text(
                    '¥${tx.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: isIncome
                          ? AppTheme.incomeColor
                          : AppTheme.expenseColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(tx.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        fontSize: 13,
                        color: _getStatusColor(tx.status),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildDetailCard(l10n, typeLabel, statusLabel, localizedDesc, localizedNote),
            const SizedBox(height: 16),
            _buildTipCard(tip),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(AppLocalizations l10n, String typeLabel, String statusLabel, String localizedDesc, String? localizedNote) {
    final tx = transaction;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildDetailRow(l10n.transactionType, typeLabel),
          _buildDetailRow(l10n.transactionDesc, localizedDesc),
          _buildDetailRow(
            l10n.transactionAmount,
            '¥${tx.amount.toStringAsFixed(2)}',
          ),
          _buildDetailRow(
            l10n.transactionTime,
            _formatDateTime(tx.date),
          ),
          if (tx.bankName != null && tx.bankName!.isNotEmpty)
            _buildDetailRow(l10n.relatedBankCard, tx.bankName!),
          if (localizedNote != null && localizedNote.isNotEmpty)
            _buildDetailRow(l10n.transactionRemark, localizedNote),
          _buildDetailRow(l10n.transactionStatus, statusLabel),
          _buildDetailRow(l10n.transactionId, tx.id),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard(String tip) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 18, color: Colors.orange),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              tip,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} '
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _getTypeLabel(TransactionType type, AppLocalizations l10n) {
    switch (type) {
      case TransactionType.deposit:
        return l10n.typeDeposit;
      case TransactionType.withdraw:
        return l10n.typeWithdraw;
      case TransactionType.transferOut:
        return l10n.typeTransferOut;
      case TransactionType.transferIn:
        return l10n.typeTransferIn;
    }
  }

  String _getStatusLabel(String status, AppLocalizations l10n) {
    switch (status) {
      case '成功':
        return l10n.statusSuccess;
      case '失败':
        return l10n.statusFailed;
      case '处理中':
        return l10n.statusProcessing;
      default:
        return status;
    }
  }

  String _getTip(TransactionType type, AppLocalizations l10n) {
    switch (type) {
      case TransactionType.deposit:
        return l10n.depositTip;
      case TransactionType.withdraw:
        return l10n.withdrawTip;
      case TransactionType.transferOut:
        return l10n.transferOutTip;
      case TransactionType.transferIn:
        return l10n.transferInTip;
    }
  }

  String _getLocalizedDescription(Transaction tx, AppLocalizations l10n) {
    switch (tx.description) {
      case '充值成功':
        return l10n.descDepositSuccess;
      case '提现成功':
        return l10n.descWithdrawSuccess;
      case '充值失败':
        return l10n.descDepositFailed;
      case '提现失败':
        return l10n.descWithdrawFailed;
      case '收到转账':
        return l10n.descReceivedTransfer;
      case '转账处理中':
        return l10n.descTransferProcessing;
      default:
        if (tx.description.startsWith('转账给')) {
          final counterparty = tx.description.substring(3);
          return l10n.descTransferTo(counterparty);
        }
        return tx.description;
    }
  }

  String? _getLocalizedNote(Transaction tx, AppLocalizations l10n) {
    if (tx.note == null || tx.note!.isEmpty) return null;
    final note = tx.note!;
    if (note.startsWith('到账')) {
      final match = RegExp(r'到账¥([\d.]+)，手续费¥([\d.]+)').firstMatch(note);
      if (match != null) {
        final netAmount = double.parse(match.group(1)!);
        final fee = double.parse(match.group(2)!);
        return l10n.noteArrival(netAmount, fee);
      }
    }
    return note;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case '成功':
        return Colors.green;
      case '失败':
        return Colors.red;
      case '处理中':
        return Colors.orange;
      default:
        return AppTheme.hintColor;
    }
  }
}