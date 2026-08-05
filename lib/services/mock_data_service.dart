import '../models/transaction.dart';
import '../models/bank_card.dart';

class MockDataService {
  MockDataService._();

  static final BankCard _bankCard1 = BankCard(
    id: 'card_001',
    bankName: '中国银行',
    cardNumber: '6217001234567890',
    holderName: '张三',
    expiryDate: '12/28',
    cvv: '123',
    cardType: '储蓄卡',
  );

  static final BankCard _bankCard2 = BankCard(
    id: 'card_002',
    bankName: '工商银行',
    cardNumber: '6222020987654321',
    holderName: '张三',
    expiryDate: '08/27',
    cvv: '456',
    cardType: '储蓄卡',
  );

  static final List<BankCard> initialBankCards = [_bankCard1, _bankCard2];

  static List<Transaction> generateInitialTransactions() {
    final now = DateTime.now();
    return [
      Transaction(
        id: 'tx_001',
        type: TransactionType.deposit,
        description: '充值成功',
        amount: 500.00,
        date: DateTime(now.year, now.month, now.day, 9, 15),
        status: '成功',
        bankName: '中国银行(*7890)',
      ),
      Transaction(
        id: 'tx_002',
        type: TransactionType.transferOut,
        description: '转账给李四',
        amount: 200.00,
        date: DateTime(now.year, now.month, now.day, 11, 30),
        status: '成功',
        counterparty: '138****5678',
        note: '午餐AA',
      ),
      Transaction(
        id: 'tx_003',
        type: TransactionType.withdraw,
        description: '提现成功',
        amount: 300.00,
        date: DateTime(now.year, now.month, now.day, 14, 45),
        status: '成功',
        bankName: '工商银行(*4321)',
      ),
      Transaction(
        id: 'tx_004',
        type: TransactionType.transferIn,
        description: '收到转账',
        amount: 88.00,
        date: DateTime(now.year, now.month, now.day, 16, 20),
        status: '成功',
        counterparty: '王小明',
        note: '购物退款',
      ),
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
        description: '转账给赵六',
        amount: 66.00,
        date: DateTime(now.year, now.month, now.day - 1, 14, 15),
        status: '成功',
        counterparty: '139****1234',
        note: '',
      ),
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
      Transaction(
        id: 'tx_009',
        type: TransactionType.deposit,
        description: '充值成功',
        amount: 200.00,
        date: DateTime(now.year, now.month, now.day - 3, 11, 20),
        status: '成功',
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
        description: '收到转账',
        amount: 300.00,
        date: DateTime(now.year, now.month, now.day - 5, 14, 50),
        status: '成功',
        counterparty: '周八',
        note: '房租',
      ),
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

  static const double initialBalance = 8888.88;
}