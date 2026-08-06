/// Internal message catalog for Wallet Bao.
///
/// Separated from [AppLocalizations] for maintainability.
/// Each language has its own implementation of this abstract class.
abstract class Messages {
  String get appTitle;
  String get navHome;
  String get navTransactions;
  String get navBankCards;
  String get navProfile;
  String get welcomeBack;
  String get accountBalance;
  String get availableBalance;
  String get vip;
  String get deposit;
  String get withdraw;
  String get transfer;
  String get bindCard;
  String get recentTransactions;
  String get viewAll;
  String get noTransactions;
  String get simulateReceive;
  String get amount;
  String get otherPersonName;
  String get enterOtherPersonName;
  String get cancel;
  String get confirm;
  String get pleaseEnterValidAmount;
  String get pleaseEnterOtherPersonName;
  String receivedTransfer(String amount);
  String get currentBalance;
  String get rechargeAmount;
  String get selectPaymentCard;
  String get expectedArrivalTime;
  String get confirmRecharge;
  String get singleRechargeLimit;
  String get pleaseSelectPaymentCard;
  String get confirmRechargeTitle;
  String confirmRechargeMessage(String amount);
  String get rechargeSuccess;
  String arrivedAmount(String amount);
  String get rechargeFailed;
  String get pleaseTryLater;
  String get withdrawableBalance;
  String get withdrawAmount;
  String get withdrawExceedsBalance;
  String get insufficientAvailableBalance;
  String get withdrawAll;
  String get selectReceiveCard;
  String get handlingFee;
  String get actualArrivalAmount;
  String get confirmWithdraw;
  String confirmWithdrawWithAmount(String amount);
  String withdrawExceedsBalanceMsg(String balance);
  String withdrawAmountMustExceedFee(String fee);
  String get pleaseSelectReceiveCard;
  String get confirmWithdrawTitle;
  String confirmWithdrawMessage(String amount, String netAmount);
  String get withdrawSuccess;
  String arrivalIn2Hours(String netAmount);
  String get withdrawFailed;
  String get transferAccountBalance;
  String get receiver;
  String get phoneOrUsername;
  String get enterPhoneOrUsername;
  String get verify;
  String get userExists;
  String get receiverVerified;
  String get remark;
  String get addRemark;
  String get confirmTransfer;
  String confirmTransferWithAmount(String amount);
  String get userVerifiedSuccess;
  String get pleaseVerifyReceiverFirst;
  String get insufficientBalanceForTransfer;
  String get confirmTransferTitle;
  String confirmTransferMessage(String receiver, String amount);
  String get transferSuccess;
  String transferredAmount(String receiver, String amount);
  String get transferFailed;
  String get transactionRecords;
  String get searchTransaction;
  String get all;
  String get income;
  String get expense;
  String get refreshedLatestRecords;
  String get bankCardManagement;
  String get addNewBankCard;
  String get bankInfoEncrypted;
  String get confirmDelete;
  String confirmDeleteMessage(String bankName);
  String get bankCardDeleted;
  String get addBankCard;
  String get selectBank;
  String get otherBank;
  String get enterBankName;
  String get suchAsBankName;
  String get cardNumber;
  String get enterCardNumber;
  String get holderName;
  String get enterHolderName;
  String get validityPeriod;
  String get pleaseSelectValidity;
  String get cvv;
  String get bankInfoEncryptedForPayment;
  String get confirmAdd;
  String get pleaseSelectBank;
  String get enterCorrectCardNumber;
  String get enterCorrectCvv;
  String bankCardAddedSuccess(String expiry);
  String get bankCardAddFailed;
  String get transactionDetail;
  String get transactionType;
  String get transactionDesc;
  String get transactionAmount;
  String get transactionTime;
  String get counterpartyInfo;
  String get relatedBankCard;
  String get transactionRemark;
  String get transactionStatus;
  String get transactionId;
  String get friendlyReminder;
  String get depositTip;
  String get withdrawTip;
  String get transferOutTip;
  String get transferInTip;
  String get statusSuccess;
  String get statusFailed;
  String get statusProcessing;
  String get typeDeposit;
  String get typeWithdraw;
  String get typeTransferOut;
  String get typeTransferIn;
  String get holderLabel;
  String get validityLabel;
  String get customerService;
  String get privacyPolicy;
  String get aboutWalletBao;
  String get settings;
  String userID(String userId);
  String get done;
  String get noBankCardAvailable;
  String get trend7Days;
  String get incomeLabel;
  String get expenseLabel;
  String get userPrefix;
  String get cvvPlaceholder;
  String get debitCard;
  String get holderDefaultName;
  String get bankBoc;
  String get bankIcbc;
  String get bankCcb;
  String get bankCmb;
  String get bankBocom;
  String get defaultUserName;
  String get defaultUserId;
  String get descDepositSuccess;
  String get descWithdrawSuccess;
  String descTransferTo(String counterparty);
  String get descReceivedTransfer;
  String get descTransferProcessing;
  String get descDepositFailed;
  String get descWithdrawFailed;
  String noteArrival(double netAmount, double fee);
  String get filterAll;
  String get filterIncome;
  String get filterExpense;
  String get language;
  String get currentLanguage;
  String get switchLanguage;
  String get languageChinese;
  String get languageEnglish;

  factory Messages.of(String languageCode) {
    switch (languageCode) {
      case 'zh':
        return _ZhMessages();
      case 'en':
      default:
        return _EnMessages();
    }
  }
}

class _EnMessages implements Messages {
  @override
  String get appTitle => 'Wallet Bao';
  @override
  String get navHome => 'Home';
  @override
  String get navTransactions => 'Transactions';
  @override
  String get navBankCards => 'Cards';
  @override
  String get navProfile => 'Profile';
  @override
  String get welcomeBack => 'Welcome back, enjoy your experience';
  @override
  String get accountBalance => 'Account Balance';
  @override
  String get availableBalance => 'Available balance, updated in real time';
  @override
  String get vip => 'VIP';
  @override
  String get deposit => 'Deposit';
  @override
  String get withdraw => 'Withdraw';
  @override
  String get transfer => 'Transfer';
  @override
  String get bindCard => 'Add Card';
  @override
  String get recentTransactions => 'Recent Transactions';
  @override
  String get viewAll => 'View All';
  @override
  String get noTransactions => 'No transactions yet';
  @override
  String get simulateReceive => 'Simulate Incoming';
  @override
  String get amount => 'Amount';
  @override
  String get otherPersonName => 'Sender Name';
  @override
  String get enterOtherPersonName => 'Enter sender name';
  @override
  String get cancel => 'Cancel';
  @override
  String get confirm => 'Confirm';
  @override
  String get pleaseEnterValidAmount => 'Please enter a valid amount';
  @override
  String get pleaseEnterOtherPersonName => 'Please enter sender name';
  @override
  String receivedTransfer(String amount) => 'Received ¥$amount transfer';
  @override
  String get currentBalance => 'Current Balance';
  @override
  String get rechargeAmount => 'Recharge Amount';
  @override
  String get selectPaymentCard => 'Select Payment Card';
  @override
  String get expectedArrivalTime =>
      'Estimated arrival: within 2 hours, actual time depends on bank processing';
  @override
  String get confirmRecharge => 'Confirm Recharge';
  @override
  String get singleRechargeLimit => 'Single recharge cannot exceed ¥50,000';
  @override
  String get pleaseSelectPaymentCard => 'Please select a payment card';
  @override
  String get confirmRechargeTitle => 'Confirm Recharge';
  @override
  String confirmRechargeMessage(String amount) =>
      'Recharge ¥$amount to Wallet Bao, confirm?';
  @override
  String get rechargeSuccess => 'Recharge Successful';
  @override
  String arrivedAmount(String amount) => '¥$amount has arrived';
  @override
  String get rechargeFailed => 'Recharge Failed';
  @override
  String get pleaseTryLater => 'Please try again later';
  @override
  String get withdrawableBalance => 'Available for Withdrawal';
  @override
  String get withdrawAmount => 'Withdrawal Amount';
  @override
  String get withdrawExceedsBalance =>
      'Withdrawal amount cannot exceed available balance';
  @override
  String get insufficientAvailableBalance => 'Insufficient available balance';
  @override
  String get withdrawAll => 'Withdraw All';
  @override
  String get selectReceiveCard => 'Select Receiving Card';
  @override
  String get handlingFee => 'Handling Fee';
  @override
  String get actualArrivalAmount => 'Actual Arrival Amount';
  @override
  String get confirmWithdraw => 'Confirm Withdrawal';
  @override
  String confirmWithdrawWithAmount(String amount) => 'Withdraw ¥$amount';
  @override
  String withdrawExceedsBalanceMsg(String balance) =>
      'Withdrawal amount cannot exceed available balance ¥$balance';
  @override
  String withdrawAmountMustExceedFee(String fee) =>
      'Withdrawal amount must exceed the fee ¥$fee';
  @override
  String get pleaseSelectReceiveCard => 'Please select a receiving card';
  @override
  String get confirmWithdrawTitle => 'Confirm Withdrawal';
  @override
  String confirmWithdrawMessage(String amount, String netAmount) =>
      'Withdraw ¥$amount from Wallet Bao (arrival ¥$netAmount), confirm?';
  @override
  String get withdrawSuccess => 'Withdrawal Successful';
  @override
  String arrivalIn2Hours(String netAmount) =>
      'Estimated arrival within 2 hours\nArrival amount ¥$netAmount';
  @override
  String get withdrawFailed => 'Withdrawal Failed';
  @override
  String get transferAccountBalance => 'Account Balance';
  @override
  String get receiver => 'Receiver';
  @override
  String get phoneOrUsername => 'Phone or Username';
  @override
  String get enterPhoneOrUsername => 'Enter phone or username';
  @override
  String get verify => 'Verify';
  @override
  String get userExists => 'User Found';
  @override
  String get receiverVerified => 'Receiver verified successfully';
  @override
  String get remark => 'Remark';
  @override
  String get addRemark => 'Add remark (optional)';
  @override
  String get confirmTransfer => 'Confirm Transfer';
  @override
  String confirmTransferWithAmount(String amount) => 'Transfer ¥$amount';
  @override
  String get userVerifiedSuccess => 'User verified successfully';
  @override
  String get pleaseVerifyReceiverFirst => 'Please verify the receiver first';
  @override
  String get insufficientBalanceForTransfer =>
      'Insufficient balance for transfer';
  @override
  String get confirmTransferTitle => 'Confirm Transfer';
  @override
  String confirmTransferMessage(String receiver, String amount) =>
      'Transfer ¥$amount to $receiver, confirm?';
  @override
  String get transferSuccess => 'Transfer Successful';
  @override
  String transferredAmount(String receiver, String amount) =>
      'Transferred ¥$amount to $receiver';
  @override
  String get transferFailed => 'Transfer Failed';
  @override
  String get transactionRecords => 'Transaction Records';
  @override
  String get searchTransaction => 'Search by description or counterparty';
  @override
  String get all => 'All';
  @override
  String get income => 'Income';
  @override
  String get expense => 'Expense';
  @override
  String get refreshedLatestRecords => 'Latest transactions refreshed';
  @override
  String get bankCardManagement => 'Card Management';
  @override
  String get addNewBankCard => 'Add New Card';
  @override
  String get bankInfoEncrypted => 'Your card information is encrypted and protected';
  @override
  String get confirmDelete => 'Confirm Delete';
  @override
  String confirmDeleteMessage(String bankName) =>
      'Delete $bankName card? This action cannot be undone.';
  @override
  String get bankCardDeleted => 'Card deleted';
  @override
  String get addBankCard => 'Add Bank Card';
  @override
  String get selectBank => 'Select Bank';
  @override
  String get otherBank => 'Other Bank';
  @override
  String get enterBankName => 'Enter bank name';
  @override
  String get suchAsBankName => 'e.g. SPD Bank';
  @override
  String get cardNumber => 'Card Number';
  @override
  String get enterCardNumber => 'Enter card number';
  @override
  String get holderName => 'Cardholder Name';
  @override
  String get enterHolderName => 'Enter cardholder name';
  @override
  String get validityPeriod => 'Validity';
  @override
  String get pleaseSelectValidity => 'Select validity';
  @override
  String get cvv => 'CVV';
  @override
  String get bankInfoEncryptedForPayment =>
      'Your card info is encrypted and used only for payment verification';
  @override
  String get confirmAdd => 'Confirm Add';
  @override
  String get pleaseSelectBank => 'Please select a bank';
  @override
  String get enterCorrectCardNumber => 'Please enter a valid 16-digit card number';
  @override
  String get enterCorrectCvv => 'Please enter a valid CVV';
  @override
  String bankCardAddedSuccess(String expiry) =>
      'Card added successfully! Valid until $expiry';
  @override
  String get bankCardAddFailed => 'Card addition failed, please check the info';
  @override
  String get transactionDetail => 'Transaction Detail';
  @override
  String get transactionType => 'Type';
  @override
  String get transactionDesc => 'Description';
  @override
  String get transactionAmount => 'Amount';
  @override
  String get transactionTime => 'Time';
  @override
  String get counterpartyInfo => 'Counterparty';
  @override
  String get relatedBankCard => 'Related Card';
  @override
  String get transactionRemark => 'Remark';
  @override
  String get transactionStatus => 'Status';
  @override
  String get transactionId => 'Transaction ID';
  @override
  String get friendlyReminder => 'Tips';
  @override
  String get depositTip =>
      'Recharge usually arrives within 2 hours. Please contact support if needed.';
  @override
  String get withdrawTip =>
      'Withdrawal usually arrives within 2 hours. Max limit ¥50,000 per transaction.';
  @override
  String get transferOutTip =>
      'Funds will be deducted immediately. Please verify the receiver before transferring.';
  @override
  String get transferInTip =>
      'Incoming transfers arrive in real time and are available immediately.';
  @override
  String get statusSuccess => 'Success';
  @override
  String get statusFailed => 'Failed';
  @override
  String get statusProcessing => 'Processing';
  @override
  String get typeDeposit => 'Deposit';
  @override
  String get typeWithdraw => 'Withdrawal';
  @override
  String get typeTransferOut => 'Transfer Out';
  @override
  String get typeTransferIn => 'Transfer In';
  @override
  String get holderLabel => 'Cardholder';
  @override
  String get validityLabel => 'Valid Thru';
  @override
  String get customerService => 'Customer Service';
  @override
  String get privacyPolicy => 'Privacy Policy';
  @override
  String get aboutWalletBao => 'About Wallet Bao';
  @override
  String get settings => 'Settings';
  @override
  String userID(String userId) => 'ID: $userId';
  @override
  String get done => 'Done';
  @override
  String get noBankCardAvailable => 'No bank card available, please add one';
  @override
  String get trend7Days => '7-Day Transaction Trend';
  @override
  String get incomeLabel => 'Income';
  @override
  String get expenseLabel => 'Expense';
  @override
  String get userPrefix => 'User ';
  @override
  String get cvvPlaceholder => 'CVV';
  @override
  String get debitCard => 'Debit Card';
  @override
  String get holderDefaultName => 'John Doe';
  @override
  String get bankBoc => 'Bank of China';
  @override
  String get bankIcbc => 'ICBC';
  @override
  String get bankCcb => 'China Construction Bank';
  @override
  String get bankCmb => 'China Merchants Bank';
  @override
  String get bankBocom => 'Bank of Communications';
  @override
  String get defaultUserName => 'John';
  @override
  String get defaultUserId => '10086';
  @override
  String get descDepositSuccess => 'Deposit successful';
  @override
  String get descWithdrawSuccess => 'Withdrawal successful';
  @override
  String descTransferTo(String counterparty) => 'Transfer to $counterparty';
  @override
  String get descReceivedTransfer => 'Received transfer';
  @override
  String get descTransferProcessing => 'Transfer processing';
  @override
  String get descDepositFailed => 'Deposit failed';
  @override
  String get descWithdrawFailed => 'Withdrawal failed';
  @override
  String noteArrival(double netAmount, double fee) =>
      'Arrived ¥${netAmount.toStringAsFixed(2)}, Fee ¥${fee.toStringAsFixed(2)}';
  @override
  String get filterAll => 'All';
  @override
  String get filterIncome => 'Income';
  @override
  String get filterExpense => 'Expense';
  @override
  String get language => 'Language';
  @override
  String get currentLanguage => 'Current';
  @override
  String get switchLanguage => 'Switch Language';
  @override
  String get languageChinese => 'Chinese';
  @override
  String get languageEnglish => 'English';
}

class _ZhMessages implements Messages {
  @override
  String get appTitle => '钱包宝';
  @override
  String get navHome => '首页';
  @override
  String get navTransactions => '交易';
  @override
  String get navBankCards => '银行卡';
  @override
  String get navProfile => '我的';
  @override
  String get welcomeBack => '欢迎回来，祝您使用愉快';
  @override
  String get accountBalance => '账户余额';
  @override
  String get availableBalance => '可用余额，实时更新';
  @override
  String get vip => 'VIP';
  @override
  String get deposit => '存款';
  @override
  String get withdraw => '提款';
  @override
  String get transfer => '转账';
  @override
  String get bindCard => '绑卡';
  @override
  String get recentTransactions => '最近交易';
  @override
  String get viewAll => '查看全部';
  @override
  String get noTransactions => '暂无交易记录';
  @override
  String get simulateReceive => '模拟收到转账';
  @override
  String get amount => '金额';
  @override
  String get otherPersonName => '对方姓名';
  @override
  String get enterOtherPersonName => '请输入对方姓名';
  @override
  String get cancel => '取消';
  @override
  String get confirm => '确认';
  @override
  String get pleaseEnterValidAmount => '请输入有效金额';
  @override
  String get pleaseEnterOtherPersonName => '请输入对方姓名';
  @override
  String receivedTransfer(String amount) => '收到 ¥$amount 转账';
  @override
  String get currentBalance => '当前余额';
  @override
  String get rechargeAmount => '充值金额';
  @override
  String get selectPaymentCard => '选择支付银行卡';
  @override
  String get expectedArrivalTime => '预计到账时间：2小时内到账，实际以银行处理时间为准';
  @override
  String get confirmRecharge => '确认充值';
  @override
  String get singleRechargeLimit => '单次充值金额不能超过 ¥50,000';
  @override
  String get pleaseSelectPaymentCard => '请选择支付银行卡';
  @override
  String get confirmRechargeTitle => '确认充值';
  @override
  String confirmRechargeMessage(String amount) => '将向钱包宝充值 ¥$amount，是否确认？';
  @override
  String get rechargeSuccess => '充值成功';
  @override
  String arrivedAmount(String amount) => '已到账 ¥$amount';
  @override
  String get rechargeFailed => '充值失败';
  @override
  String get pleaseTryLater => '请稍后重试';
  @override
  String get withdrawableBalance => '可提现余额';
  @override
  String get withdrawAmount => '提现金额';
  @override
  String get withdrawExceedsBalance => '提现金额不可超过可用余额';
  @override
  String get insufficientAvailableBalance => '可用余额不足';
  @override
  String get withdrawAll => '全部提现';
  @override
  String get selectReceiveCard => '选择到账银行卡';
  @override
  String get handlingFee => '手续费';
  @override
  String get actualArrivalAmount => '实际到账金额';
  @override
  String get confirmWithdraw => '确认提现';
  @override
  String confirmWithdrawWithAmount(String amount) => '确认提现 ¥$amount';
  @override
  String withdrawExceedsBalanceMsg(String balance) =>
      '提现金额不可超过可用余额¥$balance';
  @override
  String withdrawAmountMustExceedFee(String fee) =>
      '提现金额需大于手续费¥$fee';
  @override
  String get pleaseSelectReceiveCard => '请选择到账银行卡';
  @override
  String get confirmWithdrawTitle => '确认提现';
  @override
  String confirmWithdrawMessage(String amount, String netAmount) =>
      '将从钱包宝提现 ¥$amount（到账 ¥$netAmount），是否确认？';
  @override
  String get withdrawSuccess => '提现成功';
  @override
  String arrivalIn2Hours(String netAmount) =>
      '预计2小时内到账\n到账金额 ¥$netAmount';
  @override
  String get withdrawFailed => '提现失败';
  @override
  String get transferAccountBalance => '账户余额';
  @override
  String get receiver => '收款人';
  @override
  String get phoneOrUsername => '手机号或用户名';
  @override
  String get enterPhoneOrUsername => '请输入手机号或用户名';
  @override
  String get verify => '验证';
  @override
  String get userExists => '用户存在';
  @override
  String get receiverVerified => '收款人验证成功';
  @override
  String get remark => '备注';
  @override
  String get addRemark => '添加备注（选填）';
  @override
  String get confirmTransfer => '确认转账';
  @override
  String confirmTransferWithAmount(String amount) => '确认转账 ¥$amount';
  @override
  String get userVerifiedSuccess => '用户验证成功';
  @override
  String get pleaseVerifyReceiverFirst => '请先验证收款人';
  @override
  String get insufficientBalanceForTransfer => '余额不足，无法转账';
  @override
  String get confirmTransferTitle => '确认转账';
  @override
  String confirmTransferMessage(String receiver, String amount) =>
      '将向 $receiver 转账 ¥$amount，是否确认？';
  @override
  String get transferSuccess => '转账成功';
  @override
  String transferredAmount(String receiver, String amount) =>
      '已向 $receiver 转账 ¥$amount';
  @override
  String get transferFailed => '转账失败';
  @override
  String get transactionRecords => '交易记录';
  @override
  String get searchTransaction => '搜索交易描述或对方信息';
  @override
  String get all => '全部';
  @override
  String get income => '收入';
  @override
  String get expense => '支出';
  @override
  String get refreshedLatestRecords => '已刷新最新交易记录';
  @override
  String get bankCardManagement => '银行卡管理';
  @override
  String get addNewBankCard => '添加新银行卡';
  @override
  String get bankInfoEncrypted => '您的银行卡信息已加密保护，请放心使用';
  @override
  String get confirmDelete => '确认删除';
  @override
  String confirmDeleteMessage(String bankName) =>
      '确定要删除 $bankName 银行卡吗？此操作不可恢复。';
  @override
  String get bankCardDeleted => '银行卡已删除';
  @override
  String get addBankCard => '添加银行卡';
  @override
  String get selectBank => '选择银行';
  @override
  String get otherBank => '其他银行';
  @override
  String get enterBankName => '请输入开户行';
  @override
  String get suchAsBankName => '如：浦发银行';
  @override
  String get cardNumber => '卡号';
  @override
  String get enterCardNumber => '请输入银行卡号';
  @override
  String get holderName => '持卡人姓名';
  @override
  String get enterHolderName => '请输入持卡人姓名';
  @override
  String get validityPeriod => '有效期';
  @override
  String get pleaseSelectValidity => '请选择有效期';
  @override
  String get cvv => 'CVV';
  @override
  String get bankInfoEncryptedForPayment =>
      '您的银行卡信息已加密保护，仅用于支付验证';
  @override
  String get confirmAdd => '确认添加';
  @override
  String get pleaseSelectBank => '请选择开户行';
  @override
  String get enterCorrectCardNumber => '请输入正确的16位卡号';
  @override
  String get enterCorrectCvv => '请输入正确的CVV';
  @override
  String bankCardAddedSuccess(String expiry) =>
      '银行卡添加成功！有效期至 $expiry';
  @override
  String get bankCardAddFailed => '银行卡添加失败，请检查信息';
  @override
  String get transactionDetail => '交易详情';
  @override
  String get transactionType => '交易类型';
  @override
  String get transactionDesc => '交易描述';
  @override
  String get transactionAmount => '交易金额';
  @override
  String get transactionTime => '交易时间';
  @override
  String get counterpartyInfo => '对方信息';
  @override
  String get relatedBankCard => '关联银行卡';
  @override
  String get transactionRemark => '备注';
  @override
  String get transactionStatus => '交易状态';
  @override
  String get transactionId => '交易单号';
  @override
  String get friendlyReminder => '温馨提示';
  @override
  String get depositTip =>
      '充值资金通常2小时内到账，具体时间以银行处理为准。如有问题请联系客服。';
  @override
  String get withdrawTip =>
      '提现资金通常2小时内到账，单笔最高提现限额 ¥50,000。如有问题请联系客服。';
  @override
  String get transferOutTip =>
      '转账成功后资金将立即扣除。请在转账前确认收款人信息无误。';
  @override
  String get transferInTip =>
      '收到的转账资金将实时到账，可立即用于消费或提现。';
  @override
  String get statusSuccess => '成功';
  @override
  String get statusFailed => '失败';
  @override
  String get statusProcessing => '处理中';
  @override
  String get typeDeposit => '充值';
  @override
  String get typeWithdraw => '提现';
  @override
  String get typeTransferOut => '转账支出';
  @override
  String get typeTransferIn => '转账收入';
  @override
  String get holderLabel => '持卡人';
  @override
  String get validityLabel => '有效期';
  @override
  String get customerService => '客服中心';
  @override
  String get privacyPolicy => '隐私政策';
  @override
  String get aboutWalletBao => '关于钱包宝';
  @override
  String get settings => '设置';
  @override
  String userID(String userId) => 'ID: $userId';
  @override
  String get done => '完成';
  @override
  String get noBankCardAvailable => '暂无可用银行卡，请先绑定';
  @override
  String get trend7Days => '近7天流水趋势';
  @override
  String get incomeLabel => '收入';
  @override
  String get expenseLabel => '支出';
  @override
  String get userPrefix => '用户';
  @override
  String get cvvPlaceholder => 'CVV';
  @override
  String get debitCard => '储蓄卡';
  @override
  String get holderDefaultName => '张三';
  @override
  String get bankBoc => '中国银行';
  @override
  String get bankIcbc => '工商银行';
  @override
  String get bankCcb => '建设银行';
  @override
  String get bankCmb => '招商银行';
  @override
  String get bankBocom => '交通银行';
  @override
  String get defaultUserName => '张三';
  @override
  String get defaultUserId => '10086';
  @override
  String get descDepositSuccess => '充值成功';
  @override
  String get descWithdrawSuccess => '提现成功';
  @override
  String descTransferTo(String counterparty) => '转账给$counterparty';
  @override
  String get descReceivedTransfer => '收到转账';
  @override
  String get descTransferProcessing => '转账处理中';
  @override
  String get descDepositFailed => '充值失败';
  @override
  String get descWithdrawFailed => '提现失败';
  @override
  String noteArrival(double netAmount, double fee) =>
      '到账¥${netAmount.toStringAsFixed(2)}，手续费¥${fee.toStringAsFixed(2)}';
  @override
  String get filterAll => '全部';
  @override
  String get filterIncome => '收入';
  @override
  String get filterExpense => '支出';
  @override
  String get language => '语言';
  @override
  String get currentLanguage => '当前';
  @override
  String get switchLanguage => '切换语言';
  @override
  String get languageChinese => '中文';
  @override
  String get languageEnglish => 'English';
}