import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/wallet_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/bank_card_widget.dart';
import '../widgets/app_dialogs.dart';
import '../models/bank_card.dart';

class BankCardsScreen extends StatefulWidget {
  const BankCardsScreen({super.key});

  @override
  State<BankCardsScreen> createState() => _BankCardsScreenState();
}

class _BankCardsScreenState extends State<BankCardsScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.bankCardManagement),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: provider.bankCards.isEmpty
                ? _buildEmptyState(l10n)
                : _buildCardList(provider.bankCards, l10n),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/add_bank_card');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Icons.add),
                label: Text(
                  l10n.addNewBankCard,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined, size: 18, color: AppTheme.primaryColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.bankInfoEncrypted,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.credit_card, size: 64, color: AppTheme.hintColor),
          const SizedBox(height: 16),
          Text(
            l10n.noTransactions,
            style: const TextStyle(color: AppTheme.hintColor),
          ),
        ],
      ),
    );
  }

  Widget _buildCardList(List<BankCard> cards, AppLocalizations l10n) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: GestureDetector(
            onLongPress: () => _showDeleteDialog(card, l10n),
            child: BankCardWidget(card: card),
          ),
        );
      },
    );
  }

  void _showDeleteDialog(BankCard card, AppLocalizations l10n) async {
    final confirmed = await showConfirmDialog(
      context: context,
      title: l10n.confirmDelete,
      message: l10n.confirmDeleteMessage(card.bankName),
      confirmLabel: l10n.confirm,
    );

    if (confirmed == null || !confirmed) return;

    final success = context.read<WalletProvider>().removeBankCard(card.id);
    if (success && mounted) {
      showAppSnackBar(context, l10n.bankCardDeleted);
    }
  }
}