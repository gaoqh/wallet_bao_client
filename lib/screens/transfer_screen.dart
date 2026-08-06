import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/wallet_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/balance_display.dart';
import '../widgets/amount_input_field.dart';
import '../widgets/app_dialogs.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _amountController = TextEditingController();
  final _receiverController = TextEditingController();
  final _remarkController = TextEditingController();
  bool _userVerified = false;
  String _verifiedUserName = '';

  @override
  void dispose() {
    _amountController.dispose();
    _receiverController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final amount = double.tryParse(_amountController.text) ?? 0;
    final isEnabled = _userVerified && amount > 0;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.transfer),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BalanceDisplay(
              label: l10n.transferAccountBalance,
              balance: provider.balance,
            ),
            const SizedBox(height: 24),
            _buildReceiverInput(),
            if (_userVerified) ...[
              const SizedBox(height: 12),
              _buildVerifiedUserInfo(),
            ],
            const SizedBox(height: 16),
            AmountInputField(
              controller: _amountController,
              label: l10n.transfer,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            _buildRemarkInput(),
            const SizedBox(height: 20),
            _buildTip(l10n.transferOutTip),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isEnabled && amount <= provider.balance
                    ? () => _handleSubmit()
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppTheme.hintColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  l10n.confirmTransfer,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReceiverInput() {
    final l10n = AppLocalizations.of(context);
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
            l10n.receiver,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _receiverController,
                  decoration: InputDecoration(
                    hintText: l10n.enterPhoneOrUsername,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: AppTheme.backgroundColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),
                  onChanged: (value) {
                    if (_userVerified) {
                      setState(() {
                        _userVerified = false;
                        _verifiedUserName = '';
                      });
                    }
                  },
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () => _verifyUser(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(l10n.verify),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVerifiedUserInfo() {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppTheme.primaryColor,
            child: Text(
              _verifiedUserName[0],
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _verifiedUserName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.receiverVerified,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: AppTheme.primaryColor),
        ],
      ),
    );
  }

  Widget _buildRemarkInput() {
    final l10n = AppLocalizations.of(context);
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
            l10n.remark,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _remarkController,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: l10n.addRemark,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: AppTheme.backgroundColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String text) {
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

  void _verifyUser() async {
    final l10n = AppLocalizations.of(context);
    final phoneOrUsername = _receiverController.text.trim();
    if (phoneOrUsername.isEmpty) {
      showAppSnackBar(context, l10n.enterPhoneOrUsername, isError: true);
      return;
    }
    showLoadingDialog(context);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    Navigator.of(context).pop();
    setState(() {
      _userVerified = true;
      _verifiedUserName = '${l10n.userPrefix}$phoneOrUsername';
    });
    showAppSnackBar(context, l10n.userVerifiedSuccess);
  }

  void _handleSubmit() async {
    final l10n = AppLocalizations.of(context);
    final provider = context.read<WalletProvider>();
    final amount = double.tryParse(_amountController.text) ?? 0;

    if (!_userVerified) {
      showAppSnackBar(context, l10n.pleaseVerifyReceiverFirst, isError: true);
      return;
    }

    if (amount <= 0) {
      showAppSnackBar(context, l10n.pleaseEnterValidAmount, isError: true);
      return;
    }

    if (amount > provider.balance) {
      showAppSnackBar(context, l10n.insufficientBalanceForTransfer, isError: true);
      return;
    }

    final confirmed = await showConfirmDialog(
      context: context,
      title: l10n.confirmTransferTitle,
      message: l10n.confirmTransferMessage(_verifiedUserName, amount),
      confirmLabel: l10n.confirmTransfer,
    );

    if (confirmed == null || !confirmed) return;

    final remark = _remarkController.text.trim();
    final success = provider.transfer(
          amount: amount,
          counterparty: _verifiedUserName,
          note: remark.isEmpty ? null : remark,
        );

    if (!mounted) return;

    if (success) {
      showResultDialog(
        context: context,
        title: l10n.transferSuccess,
        message: l10n.transferredAmount(_verifiedUserName, amount),
        isSuccess: true,
        buttonText: l10n.done,
        onButtonPressed: () {
          Navigator.of(context).pop();
        },
      );
    } else {
      showResultDialog(
        context: context,
        title: l10n.transferFailed,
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