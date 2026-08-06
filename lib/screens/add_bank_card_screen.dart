import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/bank_card.dart';
import '../providers/wallet_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_dialogs.dart';

class AddBankCardScreen extends StatefulWidget {
  const AddBankCardScreen({super.key});

  @override
  State<AddBankCardScreen> createState() => _AddBankCardScreenState();
}

class _AddBankCardScreenState extends State<AddBankCardScreen> {
  final _bankNameController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _holderNameController = TextEditingController();
  final _cvvController = TextEditingController();
  String _selectedBank = '';
  String _selectedValidity = '';

  final DateTime _firstDate = DateTime.now();
  final DateTime _lastDate = DateTime(DateTime.now().year + 3, 12, 31);

  @override
  void dispose() {
    _bankNameController.dispose();
    _cardNumberController.dispose();
    _holderNameController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.addBankCard),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBankSelector(l10n),
            if (_selectedBank == l10n.otherBank) ...[
              const SizedBox(height: 16),
              _buildTextField(
                controller: _bankNameController,
                label: l10n.enterBankName,
                hintText: l10n.suchAsBankName,
              ),
            ],
            const SizedBox(height: 16),
            _buildTextField(
              controller: _cardNumberController,
              label: l10n.cardNumber,
              hintText: l10n.enterCardNumber,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(19),
              ],
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _holderNameController,
              label: l10n.holderName,
              hintText: l10n.enterHolderName,
            ),
            const SizedBox(height: 16),
            _buildValidityAndCvv(l10n),
            const SizedBox(height: 20),
            _buildTip(l10n.bankInfoEncryptedForPayment),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _handleSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  l10n.confirmAdd,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBankSelector(AppLocalizations l10n) {
    final bankOptions = [
      l10n.bankBoc,
      l10n.bankIcbc,
      l10n.bankCcb,
      l10n.bankCmb,
      l10n.bankBocom,
    ];
    final allBanks = [...bankOptions, l10n.otherBank];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.selectBank,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final chipWidth = (constraints.maxWidth - 8) / 2;
              final rows = <Widget>[];
              for (var i = 0; i < allBanks.length; i += 2) {
                final isLastRowOdd = i + 1 >= allBanks.length;
                rows.add(
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: isLastRowOdd
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: chipWidth,
                                child: _buildBankChip(allBanks[i]),
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              SizedBox(
                                width: chipWidth,
                                child: _buildBankChip(allBanks[i]),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                width: chipWidth,
                                child: _buildBankChip(allBanks[i + 1]),
                              ),
                            ],
                          ),
                  ),
                );
              }
              return Column(children: rows);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBankChip(String bank) {
    final isSelected = _selectedBank == bank;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedBank = bank;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withOpacity(0.1)
              : AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          bank,
          style: TextStyle(
            color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hintText,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            decoration: InputDecoration(
              hintText: hintText,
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
          ),
        ],
      ),
    );
  }

  Widget _buildValidityAndCvv(AppLocalizations l10n) {
    return Column(
      children: [
        _buildValidityField(l10n),
        const SizedBox(height: 16),
        _buildCvvField(l10n),
      ],
    );
  }

  Widget _buildValidityField(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.validityPeriod,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _selectValidityDate(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: AppTheme.backgroundColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedValidity.isEmpty
                          ? l10n.pleaseSelectValidity
                          : _selectedValidity,
                      style: TextStyle(
                        color: _selectedValidity.isEmpty
                            ? AppTheme.hintColor
                            : AppTheme.textPrimary,
                      ),
                    ),
                  ),
                  const Icon(Icons.calendar_month, size: 20, color: AppTheme.hintColor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCvvField(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.cvv,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _cvvController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            decoration: InputDecoration(
              hintText: l10n.cvvPlaceholder,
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
          ),
        ],
      ),
    );
  }

  Future<void> _selectValidityDate() async {
    final initialDate = _selectedValidity.isEmpty
        ? DateTime.now()
        : _parseValidity(_selectedValidity);
    final safeInitialDate = initialDate.isBefore(_firstDate) ? _firstDate : initialDate;

    final selectedDate = await showDatePicker(
      context: context,
      firstDate: _firstDate,
      lastDate: _lastDate,
      initialDate: safeInitialDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppTheme.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppTheme.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedDate != null && mounted) {
      final month = selectedDate.month.toString().padLeft(2, '0');
      final year = selectedDate.year.toString().substring(2);
      setState(() {
        _selectedValidity = '$month/$year';
      });
    }
  }

  DateTime _parseValidity(String validity) {
    final parts = validity.split('/');
    if (parts.length == 2) {
      final month = int.parse(parts[0]);
      final year = 2000 + int.parse(parts[1]);
      return DateTime(year, month);
    }
    return DateTime.now();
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
          const Icon(Icons.shield_outlined, size: 18, color: AppTheme.primaryColor),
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

  void _handleSubmit() {
    final l10n = AppLocalizations.of(context);
    final bankName = _selectedBank == l10n.otherBank
        ? _bankNameController.text.trim()
        : _selectedBank;
    final cardNumber = _cardNumberController.text.trim();
    final holderName = _holderNameController.text.trim();
    final cvv = _cvvController.text.trim();

    if (bankName.isEmpty) {
      showAppSnackBar(context, l10n.pleaseSelectBank, isError: true);
      return;
    }

    if (cardNumber.length < 16) {
      showAppSnackBar(context, l10n.enterCorrectCardNumber, isError: true);
      return;
    }

    if (cvv.length != 3) {
      showAppSnackBar(context, l10n.enterCorrectCvv, isError: true);
      return;
    }

    if (_selectedValidity.isEmpty) {
      showAppSnackBar(context, l10n.pleaseSelectValidity, isError: true);
      return;
    }

    final card = BankCard(
      id: 'card_${DateTime.now().millisecondsSinceEpoch}',
      bankName: bankName,
      cardNumber: cardNumber,
      holderName: holderName.isEmpty ? l10n.holderDefaultName : holderName,
      expiryDate: _selectedValidity,
      cvv: cvv,
      cardType: l10n.debitCard,
    );

    final success = context.read<WalletProvider>().addBankCard(card);

    if (success) {
      showResultDialog(
        context: context,
        title: l10n.bankCardAddedSuccess(_selectedValidity),
        isSuccess: true,
        buttonText: l10n.done,
        onButtonPressed: () {
          Navigator.of(context).pop();
        },
      );
    } else {
      showAppSnackBar(context, l10n.bankCardAddFailed, isError: true);
    }
  }
}