import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/wallet_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/balance_display.dart';
import '../widgets/amount_input_field.dart';
import '../widgets/card_selector.dart';
import '../widgets/app_dialogs.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final _amountController = TextEditingController();
  String _selectedCardId = '';
  static const double _fee = 2.0;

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
    final amount = _amount;
    final exceedsBalance = amount > provider.balance;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.withdraw),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BalanceDisplay(
              label: l10n.withdrawableBalance,
              balance: provider.balance,
              color: AppTheme.expenseColor,
            ),
            const SizedBox(height: 24),
            AmountInputField(
              controller: _amountController,
              label: l10n.withdrawAmount,
              onChanged: (_) => setState(() {}),
              errorWidget: exceedsBalance
                  ? Row(
                      children: [
                        const Icon(Icons.warning_amber, size: 16, color: Colors.orange),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            l10n.withdrawExceedsBalance,
                            style: const TextStyle(fontSize: 12, color: Colors.orange),
                          ),
                        ),
                      ],
                    )
                  : null,
              extraActions: GestureDetector(
                onTap: () {
                  if (provider.balance <= 0) {
                    showAppSnackBar(context, l10n.insufficientAvailableBalance, isError: true);
                    return;
                  }
                  final fullAmount = provider.balance.toStringAsFixed(2);
                  setState(() {
                    _amountController.text = fullAmount;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.expenseColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    l10n.withdrawAll,
                    style: const TextStyle(
                      color: AppTheme.expenseColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.selectReceiveCard,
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
            _buildFeeInfo(l10n),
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
                  l10n.confirmWithdraw,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double get _amount => double.tryParse(_amountController.text) ?? 0;

  Widget _buildFeeInfo(AppLocalizations l10n) {
    final amount = _amount;
    final netAmount = amount - _fee;
    final canWithdraw = amount > _fee && amount <= (context.read<WalletProvider>().balance);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildFeeRow(l10n.handlingFee, '¥$_fee'),
          const SizedBox(height: 8),
          _buildFeeRow(
            l10n.actualArrivalAmount,
            canWithdraw ? '¥${netAmount.toStringAsFixed(2)}' : '¥0.00',
            isHighlight: true,
          ),
        ],
      ),
    );
  }

  Widget _buildFeeRow(String label, String value, {bool isHighlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isHighlight ? FontWeight.bold : FontWeight.w500,
            color: isHighlight ? AppTheme.textPrimary : AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  void _handleSubmit(dynamic selectedCard) async {
    final l10n = AppLocalizations.of(context);
    final amount = _amount;
    final provider = context.read<WalletProvider>();

    if (amount <= 0) {
      showAppSnackBar(context, l10n.pleaseEnterValidAmount, isError: true);
      return;
    }

    if (amount > provider.balance) {
      showAppSnackBar(context, l10n.withdrawExceedsBalanceMsg(provider.balance), isError: true);
      return;
    }

    if (amount <= _fee) {
      showAppSnackBar(context, l10n.withdrawAmountMustExceedFee(_fee), isError: true);
      return;
    }

    if (selectedCard == null) {
      showAppSnackBar(context, l10n.pleaseSelectReceiveCardMsg, isError: true);
      return;
    }

    final netAmount = amount - _fee;

    final confirmed = await showConfirmDialog(
      context: context,
      title: l10n.confirmWithdrawTitle,
      message: l10n.confirmWithdrawMessage(amount, netAmount),
      confirmLabel: l10n.confirmWithdraw,
    );

    if (confirmed == null || !confirmed) return;

    final success = provider.withdraw(
          amount: amount,
          card: selectedCard,
        );

    if (!mounted) return;

    if (success) {
      showResultDialog(
        context: context,
        title: l10n.withdrawSuccess,
        message: l10n.arrivalIn2Hours(netAmount),
        isSuccess: true,
        buttonText: l10n.done,
        onButtonPressed: () {
          Navigator.of(context).pop();
        },
      );
    } else {
      showResultDialog(
        context: context,
        title: l10n.withdrawFailed,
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