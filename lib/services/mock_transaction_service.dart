import '../models/transaction.dart';

/// 模拟交易数据服务
/// 提供初始交易流水列表及账户初始余额
class MockTransactionService {
  MockTransactionService._();

  /// 账户初始余额（单位：元）
  static const double initialBalance = 8888.88;

  /// 生成初始交易流水（共15条）
  /// 涵盖充值、提现、转账三大类，状态包括成功/失败/处理中
  /// 所有交易时间均为当前时间之前，避免出现未来时间
  static List<Transaction> generateInitialTransactions() {
    final now = DateTime.now();
    return [
      // —— 当天交易（使用相对时间，确保在当前时刻之前） ——
      Transaction(
        id: 'tx_001',
        type: TransactionType.deposit,
        description: '充值成功',
        amount: 500.00,
        date: now.subtract(const Duration(hours: 2)),
        status: '成功',
        bankName: '中国银行(*7890)',
      ),
      Transaction(
        id: 'tx_002',
        type: TransactionType.transferOut,
        description: '转账给李四',
        amount: 200.00,
        date: now.subtract(const Duration(hours: 4)),
        status: '成功',
        counterparty: '138****5678',
        note: '午餐AA',
      ),
      Transaction(
        id: 'tx_003',
        type: TransactionType.withdraw,
        description: '提现失败',
        amount: 300.00,
        date: now.subtract(const Duration(hours: 6)),
        status: '失败',
        bankName: '工商银行(*4321)',
      ),
      Transaction(
        id: 'tx_004',
        type: TransactionType.transferIn,
        description: '收到转账',
        amount: 88.00,
        date: now.subtract(const Duration(hours: 8)),
        status: '成功',
        counterparty: '王小明',
        note: '购物退款',
      ),
      // —— 昨日交易 ——
      Transaction(
        id: 'tx_005',
        type: TransactionType.deposit,
        description: '充值成功',
        amount: 1000.00,
        date: DateTime(now.year, now.month, now.day - 1, 10, 30),
        status: '成功',
        bankName: '中国银行(*7890)',
      ),
      Transaction(
        id: 'tx_006',
        type: TransactionType.transferOut,
        description: '转账处理中',
        amount: 66.00,
        date: DateTime(now.year, now.month, now.day - 1, 14, 15),
        status: '处理中',
        counterparty: '139****1234',
        note: '',
      ),
      // —— 前天交易 ——
      Transaction(
        id: 'tx_007',
        type: TransactionType.withdraw,
        description: '提现成功',
        amount: 200.00,
        date: DateTime(now.year, now.month, now.day - 2, 9, 0),
        status: '成功',
        bankName: '工商银行(*4321)',
      ),
      Transaction(
        id: 'tx_008',
        type: TransactionType.transferIn,
        description: '收到转账',
        amount: 150.00,
        date: DateTime(now.year, now.month, now.day - 2, 15, 40),
        status: '成功',
        counterparty: '李经理',
        note: '项目奖金',
      ),
      // —— 3天前交易 ——
      Transaction(
        id: 'tx_009',
        type: TransactionType.deposit,
        description: '充值失败',
        amount: 200.00,
        date: DateTime(now.year, now.month, now.day - 3, 11, 20),
        status: '失败',
        bankName: '中国银行(*7890)',
      ),
      Transaction(
        id: 'tx_010',
        type: TransactionType.transferOut,
        description: '转账给孙七',
        amount: 50.00,
        date: DateTime(now.year, now.month, now.day - 3, 16, 30),
        status: '成功',
        counterparty: '137****8888',
        note: '奶茶钱',
      ),
      // —— 5天前交易 ——
      Transaction(
        id: 'tx_011',
        type: TransactionType.withdraw,
        description: '提现成功',
        amount: 100.00,
        date: DateTime(now.year, now.month, now.day - 5, 10, 0),
        status: '成功',
        bankName: '工商银行(*4321)',
      ),
      Transaction(
        id: 'tx_012',
        type: TransactionType.transferIn,
        description: '转账处理中',
        amount: 300.00,
        date: DateTime(now.year, now.month, now.day - 5, 14, 50),
        status: '处理中',
        counterparty: '周八',
        note: '房租',
      ),
      // —— 7天前交易 ——
      Transaction(
        id: 'tx_013',
        type: TransactionType.deposit,
        description: '充值成功',
        amount: 500.00,
        date: DateTime(now.year, now.month, now.day - 7, 9, 30),
        status: '成功',
        bankName: '中国银行(*7890)',
      ),
      Transaction(
        id: 'tx_014',
        type: TransactionType.transferOut,
        description: '转账给吴九',
        amount: 88.00,
        date: DateTime(now.year, now.month, now.day - 7, 12, 15),
        status: '成功',
        counterparty: '135****6666',
        note: '',
      ),
      // —— 10天前交易 ——
      Transaction(
        id: 'tx_015',
        type: TransactionType.withdraw,
        description: '提现成功',
        amount: 200.00,
        date: DateTime(now.year, now.month, now.day - 10, 10, 30),
        status: '成功',
        bankName: '工商银行(*4321)',
      ),
    ];
  }
}