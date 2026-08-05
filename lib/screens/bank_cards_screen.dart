import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/bank_card_widget.dart';
import '../widgets/app_dialogs.dart';
import 'add_bank_card_screen.dart';

class BankCardsScreen extends StatelessWidget {
  const BankCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final cards = provider.bankCards;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('银行卡管理'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ...cards.map((card) {
              return BankCardWidget(
                card: card,
                showDelete: true,
                onDelete: () => _confirmDelete(context, card.id, card.bankName),
              );
            }),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddBankCardScreen(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppTheme.hintColor.withOpacity(0.3),
                    style: BorderStyle.solid,
                  ),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.add, size: 32, color: AppTheme.hintColor),
                    SizedBox(height: 8),
                    Text(
                      '添加新银行卡',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.shield_outlined, color: AppTheme.primaryColor, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '您的银行卡信息已加密保护，请放心使用',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, String cardId, String bankName) {
    showConfirmDialog(
      context: context,
      title: '确认删除',
      message: '确定要删除 $bankName 银行卡吗？此操作不可恢复。',
    ).then((confirmed) {
      if (confirmed == true) {
        final provider = context.read<WalletProvider>();
        provider.removeBankCard(cardId);
        showAppSnackBar(context, '银行卡已删除');
      }
    });
  }
}