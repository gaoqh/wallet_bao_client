import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/wallet_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/trend_chart.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/app_dialogs.dart';
import '../widgets/input_formatters.dart';
import 'transaction_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isHeaderVisible = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateStatusBar();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    super.dispose();
  }

  void _onScroll() {
    final threshold = 120.0;
    final shouldShowHeader = _scrollController.offset < threshold;
    if (shouldShowHeader != _isHeaderVisible) {
      _isHeaderVisible = shouldShowHeader;
      _updateStatusBar();
    }
  }

  void _updateStatusBar() {
    SystemChrome.setSystemUIOverlayStyle(
      _isHeaderVisible
          ? const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            )
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 10),
            Transform.translate(
              offset: const Offset(0, -30),
              child: _buildBalanceCard(context),
            ),
            Transform.translate(
              offset: const Offset(0, -30),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    _buildQuickActions(context),
                    const SizedBox(height: 16),
                    _buildTrendSection(context),
                    const SizedBox(height: 16),
                    _buildRecentTransactions(context),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showReceiveTransferDialog(context),
        backgroundColor: AppTheme.accentColor,
        icon: const Icon(Icons.add),
        label: Text(l10n.simulateReceive),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final l10n = AppLocalizations.of(context);
    return Container(
      height: 180,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primaryColor, Color(0xFF3949AB)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white,
                child: Text(
                  provider.userName[0],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      provider.userName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.welcomeBack,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.notifications_outlined, color: Colors.white, size: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  l10n.accountBalance,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    l10n.vip,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  AppTheme.formatAmountWithSymbol(provider.balance),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                    height: 1.1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l10n.availableBalance,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.hintColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildQuickAction(
            context,
            icon: Icons.account_balance_wallet,
            label: l10n.deposit,
            color: Colors.blue,
            onTap: () => Navigator.pushNamed(context, '/deposit'),
          ),
          _buildQuickAction(
            context,
            icon: Icons.money_off,
            label: l10n.withdraw,
            color: Colors.orange,
            onTap: () => Navigator.pushNamed(context, '/withdraw'),
          ),
          _buildQuickAction(
            context,
            icon: Icons.send,
            label: l10n.transfer,
            color: Colors.purple,
            onTap: () => Navigator.pushNamed(context, '/transfer'),
          ),
          _buildQuickAction(
            context,
            icon: Icons.credit_card,
            label: l10n.bindCard,
            color: Colors.teal,
            onTap: () => Navigator.pushNamed(context, '/add_bank_card'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendSection(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final trend = provider.getDailyTrend();

    return TrendChart(
      labels: (trend['labels'] as List).cast<String>(),
      incomeData: (trend['income'] as List).cast<double>(),
      expenseData: (trend['expense'] as List).cast<double>(),
    );
  }

  Widget _buildRecentTransactions(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final recent = provider.getRecentTransactions(limit: 5);
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.recentTransactions,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/transactions');
                  },
                  child: Text(
                    l10n.viewAll,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...recent.asMap().entries.map((entry) {
            final index = entry.key;
            final tx = entry.value;
            return Column(
              children: [
                if (index > 0)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Divider(height: 1, color: AppTheme.surfaceColor),
                  ),
                TransactionTile(
                  transaction: tx,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TransactionDetailScreen(
                          transaction: tx,
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          }),
          if (recent.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                l10n.noTransactions,
                style: const TextStyle(color: AppTheme.hintColor),
              ),
            ),
        ],
      ),
    );
  }

  void _showReceiveTransferDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const _TransferDialog(),
    );
  }
}

class _TransferDialog extends StatefulWidget {
  const _TransferDialog();

  @override
  State<_TransferDialog> createState() => _TransferDialogState();
}

class _TransferDialogState extends State<_TransferDialog> {
  final _amountController = TextEditingController();
  final _counterpartyController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _counterpartyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        title: Text(
          l10n.simulateReceive,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.text,
              inputFormatters: [
                AmountInputFormatter(),
              ],
              decoration: InputDecoration(
                labelText: l10n.amount,
                prefixText: '¥ ',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _counterpartyController,
              decoration: InputDecoration(
                labelText: l10n.otherPersonName,
                hintText: l10n.enterOtherPersonName,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(l10n.cancel,
                style: const TextStyle(color: AppTheme.hintColor)),
          ),
          ElevatedButton(
            onPressed: () {
              final amount =
                  double.tryParse(_amountController.text) ?? 0;
              final counterparty =
                  _counterpartyController.text.trim();
              if (amount <= 0) {
                showAppSnackBar(context, l10n.pleaseEnterValidAmount,
                    isError: true);
                return;
              }
              if (counterparty.isEmpty) {
                showAppSnackBar(context, l10n.pleaseEnterOtherPersonName,
                    isError: true);
                return;
              }
              Navigator.pop(context);
              final provider = context.read<WalletProvider>();
              provider.receiveTransfer(
                amount: amount,
                counterparty: counterparty,
              );
              showAppSnackBar(
                  context, l10n.receivedTransfer(amount));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.confirm),
          ),
        ],
      );
  }
}