import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';
import 'app_constants.dart';
import 'theme/app_theme.dart';
import 'providers/wallet_provider.dart';
import 'screens/home_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/bank_cards_screen.dart';
import 'screens/deposit_screen.dart';
import 'screens/withdraw_screen.dart';
import 'screens/transfer_screen.dart';
import 'screens/add_bank_card_screen.dart';
import 'screens/transaction_detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final provider = WalletProvider();
  await provider.loadLanguage();
  runApp(WalletBaoApp(provider: provider));
}

class WalletBaoApp extends StatelessWidget {
  final WalletProvider provider;

  const WalletBaoApp({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: provider,
      child: Consumer<WalletProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            title: '钱包宝',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.darkTheme,
            localizationsDelegates: const [
              AppLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale(provider.languageCode),
            home: const MainScreen(),
            builder: (context, child) {
              return child!;
            },
            routes: {
              '/transactions': (context) => const TransactionsScreen(),
              '/bank_cards': (context) => const BankCardsScreen(),
              '/deposit': (context) => const DepositScreen(),
              '/withdraw': (context) => const WithdrawScreen(),
              '/transfer': (context) => const TransferScreen(),
              '/add_bank_card': (context) => const AddBankCardScreen(),
              '/language': (context) => const LanguageSettingsScreen(),
            },
          );
        },
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const TransactionsScreen(),
    const BankCardsScreen(),
    const ProfileScreen(),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ScaffoldMessenger(
      key: rootScaffoldKey,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        body: _screens[_currentIndex],
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: AppTheme.cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            backgroundColor: AppTheme.cardColor,
            selectedItemColor: AppTheme.accentColor,
            unselectedItemColor: AppTheme.hintColor,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: const Icon(Icons.home),
                label: l10n.navHome,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.receipt_long_outlined),
                activeIcon: const Icon(Icons.receipt_long),
                label: l10n.navTransactions,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.credit_card_outlined),
                activeIcon: const Icon(Icons.credit_card),
                label: l10n.navBankCards,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person_outline),
                activeIcon: const Icon(Icons.person),
                label: l10n.navProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.navProfile),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 32),
            CircleAvatar(
              radius: 50,
              backgroundColor: AppTheme.primaryColor,
              child: Text(
                provider.userName[0],
                style: const TextStyle(fontSize: 36, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              provider.userName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.userID(provider.userId),
              style: const TextStyle(color: AppTheme.hintColor),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildListTile(l10n.language, Icons.language,
                      subtitle: '${l10n.currentLanguage}：${provider.languageCode == 'zh' ? l10n.languageChinese : l10n.languageEnglish}',
                      onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const LanguageSettingsScreen()));
                  }),
                  const Divider(height: 1),
                  _buildListTile(l10n.customerService, Icons.support_agent),
                  const Divider(height: 1),
                  _buildListTile(l10n.privacyPolicy, Icons.privacy_tip),
                  const Divider(height: 1),
                  _buildListTile(l10n.aboutWalletBao, Icons.info_outline),
                  const Divider(height: 1),
                  _buildListTile(l10n.settings, Icons.settings_outlined),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(String title, IconData icon,
      {String? subtitle, VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: AppTheme.accentColor),
        title: Text(
          title,
          style: const TextStyle(color: AppTheme.textPrimary),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: const TextStyle(color: AppTheme.hintColor, fontSize: 12),
              )
            : null,
        trailing: const Icon(Icons.chevron_right, color: AppTheme.hintColor),
        onTap: onTap,
      ),
    );
  }
}

class LanguageSettingsScreen extends StatelessWidget {
  const LanguageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.switchLanguage),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildLanguageTile(
            context: context,
            title: l10n.languageChinese,
            languageCode: 'zh',
            isSelected: provider.languageCode == 'zh',
            onTap: () => _switchLanguage(context, 'zh'),
          ),
          const SizedBox(height: 8),
          _buildLanguageTile(
            context: context,
            title: l10n.languageEnglish,
            languageCode: 'en',
            isSelected: provider.languageCode == 'en',
            onTap: () => _switchLanguage(context, 'en'),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageTile({
    required BuildContext context,
    required String title,
    required String languageCode,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: AppTheme.primaryColor, width: 2)
              : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppTheme.primaryColor, size: 24),
          ],
        ),
      ),
    );
  }

  void _switchLanguage(BuildContext context, String languageCode) {
    context.read<WalletProvider>().updateLanguage(languageCode);
    Navigator.pop(context);
  }
}