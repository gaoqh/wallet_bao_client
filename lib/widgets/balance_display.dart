import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// 余额展示组件
///
/// 在存款/提现/转账等操作页面顶部展示当前余额信息。
/// 通过 [label]、[balance]、[color] 参数适配不同场景。
class BalanceDisplay extends StatelessWidget {
  final String label;
  final double balance;
  final Color color;

  const BalanceDisplay({
    super.key,
    required this.label,
    required this.balance,
    this.color = AppTheme.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '¥${AppTheme.formatAmount(balance)}',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}