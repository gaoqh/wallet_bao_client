import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/bank_card.dart';
import '../theme/app_theme.dart';

/// 银行卡选择器组件
///
/// 在存款/提现等页面中提供银行卡选择功能。
/// 显示银行卡列表，支持选中状态。
///
/// [cards] 银行卡列表
/// [selectedCardId] 当前选中的银行卡ID
/// [onChanged] 选择变化回调
/// [emptyText] 无银行卡时的提示文字
class CardSelector extends StatelessWidget {
  final List<BankCard> cards;
  final String selectedCardId;
  final ValueChanged<String> onChanged;
  final String emptyText;

  const CardSelector({
    super.key,
    required this.cards,
    required this.selectedCardId,
    required this.onChanged,
    this.emptyText = '',
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final displayEmptyText = emptyText.isEmpty ? l10n.noBankCardAvailable : emptyText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (cards.isEmpty)
          _buildEmptyState(displayEmptyText)
        else
          ...cards.map((card) => _buildCardItem(card)),
      ],
    );
  }

  Widget _buildEmptyState(String emptyMessage) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Colors.orange),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              emptyMessage,
              style: const TextStyle(color: AppTheme.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardItem(BankCard card) {
    final isSelected = card.id == selectedCardId;
    return GestureDetector(
      onTap: () => onChanged(card.id),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.surfaceColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: card.cardColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(card.bankIcon, color: card.cardColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.bankName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    card.maskedNumber,
                    style: const TextStyle(
                      color: AppTheme.hintColor,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Padding(
                padding: EdgeInsets.only(left: 12),
                child: Icon(Icons.check_circle, color: AppTheme.primaryColor),
              ),
            if (!isSelected)
              const SizedBox(width: 0),
          ],
        ),
      ),
    );
  }
}