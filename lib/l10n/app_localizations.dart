import 'package:flutter/widgets.dart';

import 'messages.dart';

/// Localization delegate for Wallet Bao
///
/// Provides localized strings for Chinese (zh) and English (en).
/// Automatically loads the best matching locale from the system,
/// falling back to English when the system locale is unsupported.
class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales.contains(locale);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale) {
    _messages = Messages.of(locale.languageCode);
  }

  late final Messages _messages;

  static const List<Locale> supportedLocales = [
    Locale('zh'),
    Locale('en'),
  ];

  static const AppLocalizationsDelegate delegate = AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final localization = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    assert(localization != null, 'AppLocalizations not found in context.');
    return localization!;
  }

  String get appTitle => _messages.appTitle;
  String get navHome => _messages.navHome;
  String get navTransactions => _messages.navTransactions;
  String get navBankCards => _messages.navBankCards;
  String get navProfile => _messages.navProfile;
  String get welcomeBack => _messages.welcomeBack;
  String get accountBalance => _messages.accountBalance;
  String get availableBalance => _messages.availableBalance;
  String get vip => _messages.vip;
  String get deposit => _messages.deposit;
  String get withdraw => _messages.withdraw;
  String get transfer => _messages.transfer;
  String get bindCard => _messages.bindCard;
  String get recentTransactions => _messages.recentTransactions;
  String get viewAll => _messages.viewAll;
  String get noTransactions => _messages.noTransactions;
  String get simulateReceive => _messages.simulateReceive;
  String get amount => _messages.amount;
  String get otherPersonName => _messages.otherPersonName;
  String get enterOtherPersonName => _messages.enterOtherPersonName;
  String get cancel => _messages.cancel;
  String get confirm => _messages.confirm;
  String get pleaseEnterValidAmount => _messages.pleaseEnterValidAmount;
  String get pleaseEnterOtherPersonName => _messages.pleaseEnterOtherPersonName;
  String receivedTransfer(double amount) =>
      _messages.receivedTransfer(amount.toStringAsFixed(2));
  String get currentBalance => _messages.currentBalance;
  String get rechargeAmount => _messages.rechargeAmount;
  String get selectPaymentCard => _messages.selectPaymentCard;
  String get expectedArrivalTime => _messages.expectedArrivalTime;
  String get confirmRecharge => _messages.confirmRecharge;
  String get singleRechargeLimit => _messages.singleRechargeLimit;
  String get pleaseSelectPaymentCard => _messages.pleaseSelectPaymentCard;
  String get confirmRechargeTitle => _messages.confirmRechargeTitle;
  String confirmRechargeMessage(double amount) =>
      _messages.confirmRechargeMessage(amount.toStringAsFixed(2));
  String get rechargeSuccess => _messages.rechargeSuccess;
  String arrivedAmount(double amount) =>
      _messages.arrivedAmount(amount.toStringAsFixed(2));
  String get rechargeFailed => _messages.rechargeFailed;
  String get pleaseTryLater => _messages.pleaseTryLater;
  String get withdrawableBalance => _messages.withdrawableBalance;
  String get withdrawAmount => _messages.withdrawAmount;
  String get withdrawExceedsBalance => _messages.withdrawExceedsBalance;
  String get insufficientAvailableBalance =>
      _messages.insufficientAvailableBalance;
  String get withdrawAll => _messages.withdrawAll;
  String get selectReceiveCard => _messages.selectReceiveCard;
  String get handlingFee => _messages.handlingFee;
  String get actualArrivalAmount => _messages.actualArrivalAmount;
  String get confirmWithdraw => _messages.confirmWithdraw;
  String confirmWithdrawWithAmount(double amount) =>
      _messages.confirmWithdrawWithAmount(amount.toStringAsFixed(2));
  String withdrawExceedsBalanceMsg(double balance) =>
      _messages.withdrawExceedsBalanceMsg(balance.toStringAsFixed(2));
  String withdrawAmountMustExceedFee(double fee) =>
      _messages.withdrawAmountMustExceedFee(fee.toStringAsFixed(2));
  String get pleaseSelectReceiveCardMsg =>
      _messages.pleaseSelectReceiveCard;
  String get confirmWithdrawTitle => _messages.confirmWithdrawTitle;
  String confirmWithdrawMessage(double amount, double netAmount) =>
      _messages.confirmWithdrawMessage(
        amount.toStringAsFixed(2),
        netAmount.toStringAsFixed(2),
      );
  String get withdrawSuccess => _messages.withdrawSuccess;
  String arrivalIn2Hours(double netAmount) =>
      _messages.arrivalIn2Hours(netAmount.toStringAsFixed(2));
  String get withdrawFailed => _messages.withdrawFailed;
  String get transferAccountBalance => _messages.transferAccountBalance;
  String get receiver => _messages.receiver;
  String get phoneOrUsername => _messages.phoneOrUsername;
  String get enterPhoneOrUsername => _messages.enterPhoneOrUsername;
  String get verify => _messages.verify;
  String get userExists => _messages.userExists;
  String get receiverVerified => _messages.receiverVerified;
  String get remark => _messages.remark;
  String get addRemark => _messages.addRemark;
  String get confirmTransfer => _messages.confirmTransfer;
  String confirmTransferWithAmount(double amount) =>
      _messages.confirmTransferWithAmount(amount.toStringAsFixed(2));
  String get userVerifiedSuccess => _messages.userVerifiedSuccess;
  String get pleaseVerifyReceiverFirst => _messages.pleaseVerifyReceiverFirst;
  String get insufficientBalanceForTransfer =>
      _messages.insufficientBalanceForTransfer;
  String get confirmTransferTitle => _messages.confirmTransferTitle;
  String confirmTransferMessage(String receiver, double amount) =>
      _messages.confirmTransferMessage(
        receiver,
        amount.toStringAsFixed(2),
      );
  String get transferSuccess => _messages.transferSuccess;
  String transferredAmount(String receiver, double amount) =>
      _messages.transferredAmount(receiver, amount.toStringAsFixed(2));
  String get transferFailed => _messages.transferFailed;
  String get transactionRecords => _messages.transactionRecords;
  String get searchTransaction => _messages.searchTransaction;
  String get all => _messages.all;
  String get income => _messages.income;
  String get expense => _messages.expense;
  String get refreshedLatestRecords => _messages.refreshedLatestRecords;
  String get bankCardManagement => _messages.bankCardManagement;
  String get addNewBankCard => _messages.addNewBankCard;
  String get bankInfoEncrypted => _messages.bankInfoEncrypted;
  String get confirmDelete => _messages.confirmDelete;
  String confirmDeleteMessage(String bankName) =>
      _messages.confirmDeleteMessage(bankName);
  String get bankCardDeleted => _messages.bankCardDeleted;
  String get addBankCard => _messages.addBankCard;
  String get selectBank => _messages.selectBank;
  String get otherBank => _messages.otherBank;
  String get enterBankName => _messages.enterBankName;
  String get suchAsBankName => _messages.suchAsBankName;
  String get cardNumber => _messages.cardNumber;
  String get enterCardNumber => _messages.enterCardNumber;
  String get holderName => _messages.holderName;
  String get enterHolderName => _messages.enterHolderName;
  String get validityPeriod => _messages.validityPeriod;
  String get pleaseSelectValidity => _messages.pleaseSelectValidity;
  String get cvv => _messages.cvv;
  String get bankInfoEncryptedForPayment =>
      _messages.bankInfoEncryptedForPayment;
  String get confirmAdd => _messages.confirmAdd;
  String get pleaseSelectBank => _messages.pleaseSelectBank;
  String get enterCorrectCardNumber => _messages.enterCorrectCardNumber;
  String get enterCorrectCvv => _messages.enterCorrectCvv;
  String bankCardAddedSuccess(String expiry) =>
      _messages.bankCardAddedSuccess(expiry);
  String get bankCardAddFailed => _messages.bankCardAddFailed;
  String get transactionDetail => _messages.transactionDetail;
  String get transactionType => _messages.transactionType;
  String get transactionDesc => _messages.transactionDesc;
  String get transactionAmount => _messages.transactionAmount;
  String get transactionTime => _messages.transactionTime;
  String get counterpartyInfo => _messages.counterpartyInfo;
  String get relatedBankCard => _messages.relatedBankCard;
  String get transactionRemark => _messages.transactionRemark;
  String get transactionStatus => _messages.transactionStatus;
  String get transactionId => _messages.transactionId;
  String get friendlyReminder => _messages.friendlyReminder;
  String get depositTip => _messages.depositTip;
  String get withdrawTip => _messages.withdrawTip;
  String get transferOutTip => _messages.transferOutTip;
  String get transferInTip => _messages.transferInTip;
  String get statusSuccess => _messages.statusSuccess;
  String get statusFailed => _messages.statusFailed;
  String get statusProcessing => _messages.statusProcessing;
  String get typeDeposit => _messages.typeDeposit;
  String get typeWithdraw => _messages.typeWithdraw;
  String get typeTransferOut => _messages.typeTransferOut;
  String get typeTransferIn => _messages.typeTransferIn;
  String get holderLabel => _messages.holderLabel;
  String get validityLabel => _messages.validityLabel;
  String get customerService => _messages.customerService;
  String get privacyPolicy => _messages.privacyPolicy;
  String get aboutWalletBao => _messages.aboutWalletBao;
  String get settings => _messages.settings;
  String userID(String userId) => _messages.userID(userId);
  String get done => _messages.done;
  String get noBankCardAvailable => _messages.noBankCardAvailable;
  String get trend7Days => _messages.trend7Days;
  String get incomeLabel => _messages.incomeLabel;
  String get expenseLabel => _messages.expenseLabel;
  String get userPrefix => _messages.userPrefix;
  String get cvvPlaceholder => _messages.cvvPlaceholder;
  String get debitCard => _messages.debitCard;
  String get holderDefaultName => _messages.holderDefaultName;
  String get bankBoc => _messages.bankBoc;
  String get bankIcbc => _messages.bankIcbc;
  String get bankCcb => _messages.bankCcb;
  String get bankCmb => _messages.bankCmb;
  String get bankBocom => _messages.bankBocom;
  String get defaultUserName => _messages.defaultUserName;
  String get defaultUserId => _messages.defaultUserId;
  String get descDepositSuccess => _messages.descDepositSuccess;
  String get descWithdrawSuccess => _messages.descWithdrawSuccess;
  String descTransferTo(String counterparty) =>
      _messages.descTransferTo(counterparty);
  String get descReceivedTransfer => _messages.descReceivedTransfer;
  String get descTransferProcessing => _messages.descTransferProcessing;
  String get descDepositFailed => _messages.descDepositFailed;
  String get descWithdrawFailed => _messages.descWithdrawFailed;
  String noteArrival(double netAmount, double fee) =>
      _messages.noteArrival(netAmount, fee);
  String get filterAll => _messages.filterAll;
  String get filterIncome => _messages.filterIncome;
  String get filterExpense => _messages.filterExpense;
  String get language => _messages.language;
  String get currentLanguage => _messages.currentLanguage;
  String get switchLanguage => _messages.switchLanguage;
  String get languageChinese => _messages.languageChinese;
  String get languageEnglish => _messages.languageEnglish;
}