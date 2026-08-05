import 'package:flutter/foundation.dart';
import '../models/transaction.dart';
import '../models/bank_card.dart';
import '../services/mock_data_service.dart';

class WalletProvider extends ChangeNotifier {
  double _balance = MockDataService.initialBalance;
  final List<Transaction> _transactions = [];
  final List<BankCard> _bankCards = [];
  final String _userName = '张三';
  final String _userId = '10086';

  double get balance => _balance;
  List<Transaction> get transactions => List.unmodifiable(_transactions);
  List<BankCard> get bankCards => List.unmodifiable(_bankCards);
  String get userName => _userName;
  String get userId => _userId;

  WalletProvider() {
    _initData();
  }

  void _initData() {
    _transactions.addAll(MockDataService.generateInitialTransactions());
    _bankCards.addAll(MockDataService.initialBankCards);
    _recalculateBalance();
    notifyListeners();
  }

  void _recalculateBalance() {
    double total = MockDataService.initialBalance;
    for (final tx in _transactions) {
      if (tx.isIncome) {
        total -= tx.amount;
      } else {
        total += tx.amount;
      }
    }
    _balance = total;
  }

  List<Transaction> getRecentTransactions({int limit = 5}) {
    final sorted = [..._transactions]
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(limit).toList();
  }

  List<Transaction> getAllTransactions({
    String? filter,
    String? searchQuery,
  }) {
    List<Transaction> result = [..._transactions];

    if (filter != null && filter != '全部') {
      result = result.where((tx) {
        if (filter == '收入') return tx.isIncome;
        if (filter == '支出') return !tx.isIncome;
        return true;
      }).toList();
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      result = result.where((tx) {
        return tx.description.toLowerCase().contains(query) ||
            (tx.counterparty?.toLowerCase().contains(query) ?? false) ||
            (tx.note?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  Map<String, dynamic> getDailyTrend({int days = 7}) {
    final now = DateTime.now();
    final income = <String, double>{};
    final expense = <String, double>{};
    final labels = <String>[];

    for (int i = days - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month, now.day - i);
      final key = '${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      labels.add(key);
      income[key] = 0.0;
      expense[key] = 0.0;
    }

    for (final tx in _transactions) {
      final key = '${tx.date.month.toString().padLeft(2, '0')}-${tx.date.day.toString().padLeft(2, '0')}';
      if (labels.contains(key)) {
        if (tx.isIncome) {
          income[key] = (income[key] ?? 0) + tx.amount;
        } else {
          expense[key] = (expense[key] ?? 0) + tx.amount;
        }
      }
    }

    return {
      'labels': labels.map((e) => e).toList(),
      'income': labels.map((e) => income[e] ?? 0.0).toList(),
      'expense': labels.map((e) => expense[e] ?? 0.0).toList(),
    };
  }

  String _generateId(String prefix) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '$prefix$timestamp';
  }

  bool deposit({
    required double amount,
    required BankCard card,
  }) {
    if (amount <= 0) return false;

    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.deposit,
      description: '充值成功',
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      bankName: '${card.bankName}(*${card.lastFourDigits})',
    );

    _transactions.add(tx);
    _recalculateBalance();
    notifyListeners();
    return true;
  }

  bool withdraw({
    required double amount,
    required BankCard card,
  }) {
    if (amount <= 0) return false;
    if (amount > _balance) return false;

    final fee = 2.0;
    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.withdraw,
      description: '提现成功',
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      bankName: '${card.bankName}(*${card.lastFourDigits})',
      note: '手续费 ¥$fee',
    );

    _transactions.add(tx);
    _recalculateBalance();
    notifyListeners();
    return true;
  }

  bool transfer({
    required double amount,
    required String counterparty,
    String? note,
  }) {
    if (amount <= 0) return false;
    if (amount > _balance) return false;
    if (counterparty.isEmpty) return false;

    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.transferOut,
      description: '转账给$counterparty',
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      counterparty: counterparty,
      note: note,
    );

    _transactions.add(tx);
    _recalculateBalance();
    notifyListeners();
    return true;
  }

  bool receiveTransfer({
    required double amount,
    required String counterparty,
    String? note,
  }) {
    if (amount <= 0) return false;

    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.transferIn,
      description: '收到转账',
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      counterparty: counterparty,
      note: note,
    );

    _transactions.add(tx);
    _recalculateBalance();
    notifyListeners();
    return true;
  }

  bool addBankCard({
    required String bankName,
    required String cardNumber,
    required String holderName,
    required String expiryDate,
    required String cvv,
  }) {
    if (bankName.isEmpty) return false;
    if (cardNumber.length < 16) return false;
    if (holderName.isEmpty) return false;
    if (!_isValidExpiryDate(expiryDate)) return false;
    if (cvv.length != 3) return false;

    final card = BankCard(
      id: _generateId('card_'),
      bankName: bankName,
      cardNumber: cardNumber,
      holderName: holderName,
      expiryDate: expiryDate,
      cvv: cvv,
    );

    _bankCards.add(card);
    notifyListeners();
    return true;
  }

  bool removeBankCard(String cardId) {
    final index = _bankCards.indexWhere((c) => c.id == cardId);
    if (index == -1) return false;
    _bankCards.removeAt(index);
    notifyListeners();
    return true;
  }

  bool _isValidExpiryDate(String expiryDate) {
    final parts = expiryDate.split('/');
    if (parts.length != 2) return false;

    final month = int.tryParse(parts[0]);
    final year = int.tryParse(parts[1]);

    if (month == null || month < 1 || month > 12) return false;
    if (year == null || year < 24 || year > 30) return false;

    final now = DateTime.now();
    final cardYear = 2000 + year;
    if (cardYear < now.year) return false;
    if (cardYear == now.year && month < now.month) return false;

    return true;
  }
}