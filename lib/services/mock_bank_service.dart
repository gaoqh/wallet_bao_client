import '../models/bank_card.dart';

/// 模拟银行卡数据服务
/// 提供初始银行卡列表及相关模拟数据
class MockBankService {
  MockBankService._();

  /// 初始银行卡列表（含两张储蓄卡）
  static final List<BankCard> initialBankCards = [
    // 中国银行储蓄卡（尾号7890）
    BankCard(
      id: 'card_001',
      bankName: '中国银行',
      cardNumber: '6217001234567890',
      holderName: '张三',
      expiryDate: '12/28',
      cvv: '123',
      cardType: '储蓄卡',
    ),
    // 工商银行储蓄卡（尾号4321）
    BankCard(
      id: 'card_002',
      bankName: '工商银行',
      cardNumber: '6222020987654321',
      holderName: '张三',
      expiryDate: '08/27',
      cvv: '456',
      cardType: '储蓄卡',
    ),
  ];
}