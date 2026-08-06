import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/transaction.dart';
import '../theme/app_theme.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback? onTap;

  const TransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
  });

  Color get _statusColor {
    switch (transaction.status) {
      case '成功':
        return AppTheme.incomeColor;
      case '失败':
        return AppTheme.expenseColor;
      case '处理中':
        return Colors.orange;
      default:
        return AppTheme.hintColor;
    }
  }

  String _getLocalizedStatus(AppLocalizations l10n) {
    switch (transaction.status) {
      case '成功':
        return l10n.statusSuccess;
      case '失败':
        return l10n.statusFailed;
      case '处理中':
        return l10n.statusProcessing;
      default:
        return transaction.status;
    }
  }

  String _getLocalizedDescription(AppLocalizations l10n) {
    switch (transaction.description) {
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
        if (transaction.description.startsWith('转账给')) {
          final counterparty = transaction.description.substring(3);
          return l10n.descTransferTo(counterparty);
        }
        return transaction.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: transaction.isIncome
                      ? AppTheme.incomeColor.withOpacity(0.1)
                      : AppTheme.expenseColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  transaction.icon,
                  color: transaction.color,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getLocalizedDescription(l10n),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      transaction.formattedDate,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.hintColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${transaction.isIncome ? '+' : '-'}¥${AppTheme.formatAmount(transaction.amount)}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: transaction.color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: _statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      _getLocalizedStatus(l10n),
                      style: TextStyle(
                        fontSize: 10,
                        color: _statusColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}