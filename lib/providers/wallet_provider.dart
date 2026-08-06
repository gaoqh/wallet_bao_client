import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/messages.dart';
import '../models/transaction.dart';
import '../models/bank_card.dart';
import '../services/mock_bank_service.dart';
import '../services/mock_transaction_service.dart';

/// 钱包状态提供者
///
/// 作为全局状态管理核心，负责：
/// - 维护账户余额 [_balance]
/// - 维护交易流水列表 [_transactions]
/// - 维护绑定的银行卡列表 [_bankCards]
/// - 管理应用语言设置 [_languageCode]
/// - 提供充值/提现/转账等业务方法
///
/// 所有业务方法在操作完成后均调用 [notifyListeners]，
/// 确保监听该 Provider 的 Widget 能实时响应数据变化。
class WalletProvider extends ChangeNotifier {
  static const String _languageKey = 'app_language';

  /// 当前账户余额
  double _balance = MockTransactionService.initialBalance;

  /// 交易流水列表（按时间倒序排列展示）
  final List<Transaction> _transactions = [];

  /// 已绑定的银行卡列表
  final List<BankCard> _bankCards = [];

  /// 当前语言代码
  String _languageCode = 'zh';
  String get languageCode => _languageCode;

  /// 用户信息
  Messages _messages = Messages.of('zh');
  String get userName => _messages.defaultUserName;
  String get userId => _messages.defaultUserId;

  /// 更新语言设置并持久化
  Future<void> updateLanguage(String languageCode) async {
    _languageCode = languageCode;
    _messages = Messages.of(languageCode);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  /// 从本地缓存加载语言设置
  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString(_languageKey);
    if (savedLanguage != null && savedLanguage.isNotEmpty) {
      _languageCode = savedLanguage;
      _messages = Messages.of(savedLanguage);
      notifyListeners();
    }
  }

  // —— Getters：返回不可修改视图，防止外部直接修改内部状态 ——

  double get balance => _balance;
  List<Transaction> get transactions => List.unmodifiable(_transactions);
  List<BankCard> get bankCards => List.unmodifiable(_bankCards);

  WalletProvider() {
    _initData();
  }

  /// 初始化数据：加载模拟的交易、银行卡及初始余额
  void _initData() {
    _transactions.addAll(MockTransactionService.generateInitialTransactions());
    _bankCards.addAll(MockBankService.initialBankCards);
    _balance = MockTransactionService.initialBalance;
    notifyListeners();
  }

  // —— 查询方法 ——

  /// 获取最近 N 条交易记录（按时间倒序）
  List<Transaction> getRecentTransactions({int limit = 5}) {
    final sorted = [..._transactions]
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(limit).toList();
  }

  /// 获取所有交易记录，支持类型筛选与关键字搜索
  ///
  /// [filter] 可选值：'all' | 'income' | 'expense'
  /// [searchQuery] 搜索交易描述、交易对手、备注中的关键字
  List<Transaction> getAllTransactions({
    String? filter,
    String? searchQuery,
  }) {
    List<Transaction> result = [..._transactions];

    // 按类型筛选
    if (filter != null && filter.isNotEmpty && filter != 'all') {
      result = result.where((tx) {
        if (filter == 'income') return tx.isIncome;
        if (filter == 'expense') return !tx.isIncome;
        return true;
      }).toList();
    }

    // 按关键字搜索（忽略大小写）
    if (searchQuery != null && searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      result = result.where((tx) {
        return tx.description.toLowerCase().contains(query) ||
            (tx.counterparty?.toLowerCase().contains(query) ?? false) ||
            (tx.note?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // 结果按时间倒序排列
    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  /// 获取最近 N 天的收支趋势数据
  ///
  /// 返回结构：
  /// ```dart
  /// {
  ///   'labels': ['08-01', '08-02', ...],   // 日期标签
  ///   'income': [100.0, 0.0, ...],          // 每日收入金额
  ///   'expense': [50.0, 200.0, ...],        // 每日支出金额
  /// }
  /// ```
  Map<String, dynamic> getDailyTrend({int days = 7}) {
    final now = DateTime.now();
    final income = <String, double>{};
    final expense = <String, double>{};
    final labels = <String>[];

    // 初始化每日数据为0（日期标签为 MM-dd 格式）
    for (int i = days - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month, now.day - i);
      final key =
          '${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      labels.add(key);
      income[key] = 0.0;
      expense[key] = 0.0;
    }

    // 遍历交易记录，按日期累加收支
    for (final tx in _transactions) {
      final key =
          '${tx.date.month.toString().padLeft(2, '0')}-${tx.date.day.toString().padLeft(2, '0')}';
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

  // —— 业务方法 ——

  /// 生成唯一 ID（基于当前时间戳）
  String _generateId(String prefix) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '$prefix$timestamp';
  }

  /// 充值：向账户冲入指定金额
  ///
  /// [amount] 充值金额（必须大于0）
  /// [card] 充值所用银行卡
  /// 返回操作是否成功
  bool deposit({
    required double amount,
    required BankCard card,
  }) {
    if (amount <= 0) return false;

    _balance += amount;

    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.deposit,
      description: _messages.descDepositSuccess,
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      bankName: '${card.bankName}(*${card.lastFourDigits})',
    );

    _transactions.add(tx);
    notifyListeners();
    return true;
  }

  /// 提现：从账户提取金额到指定银行卡
  ///
  /// 提现金额包含手续费（¥2.00），手续费不从余额额外扣除，
  /// 而是从提现金额中扣除，实际到账金额 = 提现金额 - 手续费。
  ///
  /// [amount] 提现金额（必须大于0且不超过余额）
  /// [card] 到账银行卡
  /// 返回操作是否成功
  bool withdraw({
    required double amount,
    required BankCard card,
  }) {
    if (amount <= 0) return false;
    if (amount > _balance) return false;

    _balance -= amount;

    // 手续费固定为 ¥2.00，从提现金额中扣除
    final fee = 2.0;
    final netAmount = amount - fee;
    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.withdraw,
      description: _messages.descWithdrawSuccess,
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      bankName: '${card.bankName}(*${card.lastFourDigits})',
      note: _messages.noteArrival(netAmount, fee),
    );

    _transactions.add(tx);
    notifyListeners();
    return true;
  }

  /// 转账支出：向指定收款人转账
  ///
  /// [amount] 转账金额（必须大于0且不超过余额）
  /// [counterparty] 收款人名称或手机号
  /// [note] 可选备注
  /// 返回操作是否成功
  bool transfer({
    required double amount,
    required String counterparty,
    String? note,
  }) {
    if (amount <= 0) return false;
    if (amount > _balance) return false;
    if (counterparty.isEmpty) return false;

    _balance -= amount;

    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.transferOut,
      description: _messages.descTransferTo(counterparty),
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      counterparty: counterparty,
      note: note,
    );

    _transactions.add(tx);
    notifyListeners();
    return true;
  }

  /// 接收转账：收到来自他人的转账
  ///
  /// [amount] 转账金额
  /// [counterparty] 付款人名称
  /// [note] 可选备注
  bool receiveTransfer({
    required double amount,
    required String counterparty,
    String? note,
  }) {
    if (amount <= 0) return false;

    _balance += amount;

    final tx = Transaction(
      id: _generateId('tx_'),
      type: TransactionType.transferIn,
      description: _messages.descReceivedTransfer,
      amount: amount,
      date: DateTime.now(),
      status: '成功',
      counterparty: counterparty,
      note: note,
    );

    _transactions.add(tx);
    notifyListeners();
    return true;
  }

  /// 添加银行卡
  ///
  /// 校验规则：
  /// - 开户行名称不能为空
  /// - 卡号长度不少于16位
  /// - 持卡人姓名不能为空
  /// - 有效期格式必须为 MM/YY，且在当前月份之后
  /// - CVV 必须为3位数字
  bool addBankCard(BankCard card) {
    if (card.bankName.isEmpty) return false;
    if (card.cardNumber.length < 16) return false;
    if (card.holderName.isEmpty) return false;
    if (!_isValidExpiryDate(card.expiryDate)) return false;
    if (card.cvv.length != 3) return false;

    _bankCards.add(card);
    notifyListeners();
    return true;
  }

  /// 删除银行卡
  bool removeBankCard(String cardId) {
    final index = _bankCards.indexWhere((c) => c.id == cardId);
    if (index == -1) return false;
    _bankCards.removeAt(index);
    notifyListeners();
    return true;
  }

  /// 校验银行卡有效期
  ///
  /// 格式：MM/YY（如 12/28）
  /// 规则：月份 1-12，年份在当前年份之后或等于当前年份且月份未过期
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