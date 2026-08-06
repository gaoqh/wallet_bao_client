import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/wallet_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/balance_display.dart';
import '../widgets/amount_input_field.dart';
import '../widgets/card_selector.dart';
import '../widgets/app_dialogs.dart';

class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  final _amountController = TextEditingController();
  String _selectedCardId = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<WalletProvider>();
      if (provider.bankCards.isNotEmpty && _selectedCardId.isEmpty) {
        _selectedCardId = provider.bankCards.first.id;
      }
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final cards = provider.bankCards;
    final selectedCard = cards.where((c) => c.id == _selectedCardId).firstOrNull;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.deposit),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BalanceDisplay(
              label: l10n.currentBalance,
              balance: provider.balance,
              color: AppTheme.incomeColor,
            ),
            const SizedBox(height: 24),
            AmountInputField(
              controller: _amountController,
              label: l10n.rechargeAmount,
              quickAmounts: const ['100', '500', '1000'],
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.selectPaymentCard,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            CardSelector(
              cards: cards,
              selectedCardId: _selectedCardId,
              onChanged: (id) => setState(() => _selectedCardId = id),
            ),
            const SizedBox(height: 20),
            _buildTip(l10n.expectedArrivalTime),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => _handleSubmit(selectedCard),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  l10n.confirmRecharge,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 18, color: AppTheme.primaryColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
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

  void _handleSubmit(dynamic selectedCard) async {
    final l10n = AppLocalizations.of(context);
    final amount = double.tryParse(_amountController.text) ?? 0;

    if (amount <= 0) {
      showAppSnackBar(context, l10n.pleaseEnterValidAmount, isError: true);
      return;
    }

    if (amount > 50000) {
      showAppSnackBar(context, l10n.singleRechargeLimit, isError: true);
      return;
    }

    if (selectedCard == null) {
      showAppSnackBar(context, l10n.pleaseSelectPaymentCard, isError: true);
      return;
    }

    final confirmed = await showConfirmDialog(
      context: context,
      title: l10n.confirmRechargeTitle,
      message: l10n.confirmRechargeMessage(amount),
      confirmLabel: l10n.confirmRecharge,
    );

    if (confirmed == null || !confirmed) return;

    final success = context.read<WalletProvider>().deposit(
          amount: amount,
          card: selectedCard,
        );

    if (!mounted) return;

    if (success) {
      showResultDialog(
        context: context,
        title: l10n.rechargeSuccess,
        message: l10n.arrivedAmount(amount),
        isSuccess: true,
        buttonText: l10n.done,
        onButtonPressed: () {
          Navigator.of(context).pop();
        },
      );
    } else {
      showResultDialog(
        context: context,
        title: l10n.rechargeFailed,
        message: l10n.pleaseTryLater,
        isSuccess: false,
        buttonText: l10n.done,
        onButtonPressed: () {
          Navigator.of(context).pop();
        },
      );
    }
  }
}