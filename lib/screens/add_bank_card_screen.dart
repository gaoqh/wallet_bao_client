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

  final List<String> _validityOptions = [
    '01/26',
    '02/26',
    '03/26',
    '04/26',
    '05/26',
    '06/26',
    '07/26',
    '08/26',
    '09/26',
    '10/26',
    '11/26',
    '12/26',
    '01/27',
    '02/27',
    '03/27',
    '04/27',
    '05/27',
    '06/27',
    '07/27',
    '08/27',
    '09/27',
    '10/27',
    '11/27',
    '12/27',
    '01/28',
    '02/28',
    '03/28',
    '04/28',
    '05/28',
    '06/28',
  ];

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
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...bankOptions.map((bank) => _buildBankChip(bank)),
              _buildBankChip(l10n.otherBank),
            ],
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withOpacity(0.1)
              : AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
          ),
        ),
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
    return Row(
      children: [
        Expanded(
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedValidity.isEmpty ? null : _selectedValidity,
                    hint: Text(
                      l10n.pleaseSelectValidity,
                      style: const TextStyle(color: AppTheme.hintColor),
                    ),
                    items: _validityOptions.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedValidity = value ?? '';
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  controller: _cvvController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                decoration: InputDecoration(
                    hintText: l10n.cvvPlaceholder,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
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
          Navigator.of(context).pop();
        },
      );
    } else {
      showAppSnackBar(context, l10n.bankCardAddFailed, isError: true);
    }
  }
}