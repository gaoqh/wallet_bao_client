import 'package:flutter/material.dart';
import 'input_formatters.dart';
import '../theme/app_theme.dart';

/// 金额输入框组件
///
/// 提供统一的金额输入UI，包括¥符号、输入框和快捷金额按钮。
/// 使用 [AmountInputFormatter] 限制输入格式。
///
/// [controller] 输入控制器
/// [label] 输入框标签（如"充值金额"、"提现金额"）
/// [quickAmounts] 快捷金额列表（如 ['100', '500', '1000']）
/// [onChanged] 内容变化回调
/// [extraActions] 额外操作（如"全部提现"按钮）
class AmountInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final List<String> quickAmounts;
  final ValueChanged<String>? onChanged;
  final Widget? extraActions;
  final Widget? errorWidget;

  const AmountInputField({
    super.key,
    required this.controller,
    required this.label,
    this.quickAmounts = const [],
    this.onChanged,
    this.extraActions,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '¥',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.text,
                  inputFormatters: [AmountInputFormatter()],
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: '0.00',
                    hintStyle: TextStyle(color: AppTheme.hintColor),
                  ),
                  onChanged: onChanged,
                ),
              ),
            ],
          ),
          if (errorWidget != null) ...[
            const SizedBox(height: 8),
            errorWidget!,
          ],
          if (extraActions != null) ...[
            const SizedBox(height: 16),
            extraActions!,
          ],
          if (quickAmounts.isNotEmpty) ...[
            const SizedBox(height: 16),
            Row(
              children: quickAmounts.asMap().entries.map((entry) {
                final isLast = entry.key == quickAmounts.length - 1;
                return Padding(
                  padding: EdgeInsets.only(right: isLast ? 0 : 12),
                  child: _buildQuickAmount(entry.value),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQuickAmount(String amount) {
    return GestureDetector(
      onTap: () {
        controller.text = amount;
        onChanged?.call(amount);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          '¥$amount',
          style: const TextStyle(
            color: AppTheme.primaryColor,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}