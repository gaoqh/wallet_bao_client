# 钱包宝 (Wallet Bao)

一款基于 Flutter 开发的移动端电子钱包 Demo 应用。数据全部使用 Mock（模拟数据），无需真实 API 或后端服务即可完整运行，适合用于状态管理方案验证与业务架构演示。

---

## 目录

- [1. 项目介绍](#1-项目介绍)
- [2. 功能特性](#2-功能特性)
- [3. 运行步骤](#3-运行步骤)
- [4. 状态管理方案及理由](#4-状态管理方案及理由)
- [5. 核心业务逻辑说明](#5-核心业务逻辑说明)
- [6. 项目结构](#6-项目结构)
- [7. 截图](#7-截图)
- [8. API 交互 Sequence Diagram](#8-api-交互-sequence-diagram)
- [9. 设计思路文档](#9-设计思路文档)
- [10. 技术栈](#10-技术栈)
- [11. 假设与决策](#11-假设与决策)
- [12. License](#12-license)

---

## 1. 项目介绍

**钱包宝** 是一款面向 C 端用户的电子钱包 Demo 应用，完整覆盖「账户总览 → 充值 → 提现 → 转账 → 交易记录 → 银行卡管理」这一整套闭环金融业务流程。

应用以「钱包」为核心载体，围绕「余额」与「交易流水」这两个核心数据进行业务设计：

- 用户可在首页 Dashboard 查看当前余额、近 7 天收支趋势图与最近交易；
- 通过「存款 / 提款 / 转账」三个核心操作完成资金流转；
- 所有操作均会实时更新余额与交易流水，并通过 `notifyListeners()` 驱动所有页面响应式刷新；
- 操作成功后通过 **结果对话框 (Dialog)** 进行反馈，替代传统 SnackBar，确保用户感知明确。

---

## 2. 功能特性

| 模块 | 功能点 |
|------|--------|
| 首页 Dashboard | 余额卡片、4 个快捷操作入口、近 7 天收支双折线趋势图、最近 5 条交易、模拟收到转账 |
| 存款（充值） | 选择银行卡、快捷金额（100/500/1000）、实时金额格式化、确认对话框、结果反馈 |
| 提款（提现） | 余额校验、¥2 固定手续费计算、「全部提现」快捷操作、到账金额预览、余额不足提示 |
| 转账 | 收款人验证、金额输入、备注支持、余额校验、成功/失败反馈 |
| 交易记录 | 全部 / 收入 / 支出 筛选、关键字搜索、交易详情查看 |
| 银行卡管理 | 新增银行卡（校验 16 位卡号、有效期、CVV）、删除银行卡 |
| 我的 | 用户信息展示、客服中心、隐私政策、关于、设置等占位入口 |

---

## 3. 运行步骤

### 前置条件

- [Flutter SDK](https://docs.flutter.dev/get-started) `>= 3.22.0 < 4.0.0`
- Dart SDK `>= 3.4.0 < 4.0.0`
- iOS / Android 模拟器或真机

### 安装与运行

```bash
# 1. 进入项目目录
cd wallet_bao

# 2. 安装依赖
flutter pub get

# 3. 运行项目（连接模拟器或真机后）
flutter run

# 4. 运行测试
flutter test
```

### 生成 Release 版本

```bash
# Android APK
flutter build apk --release

# iOS IPA (需要 macOS + Xcode)
flutter build ipa --release
```

### 代码质量检查

```bash
# 分析代码
flutter analyze

# 格式化代码
dart format lib/
```

---

## 4. 状态管理方案及理由

本项目使用 **Provider + ChangeNotifier** 作为状态管理方案。

### 方案选型

```
UI Widget  ──watch/read──▶  WalletProvider (ChangeNotifier)
                                  │
                                  ▼
                         内部状态：
                         - _balance      (账户余额)
                         - _transactions (交易流水列表)
                         - _bankCards    (银行卡列表)
                                  │
                         业务方法：
                         - deposit() / withdraw() / transfer()
                         - addBankCard() / removeBankCard()
                         - getDailyTrend() / getAllTransactions()
                                  │
                         每次操作后 → notifyListeners() → 全局刷新
```

### 选择理由

| 维度 | 说明 |
|------|------|
| **简洁轻量** | Provider 是 Flutter 官方推荐方案，API 极简，学习成本低，非常适合中小型应用 |
| **全局共享** | 通过 `ChangeNotifierProvider` 一次性注入，任何页面均可通过 `context.watch<T>()` 响应式获取数据 |
| **响应式更新** | `ChangeNotifier` + `notifyListeners()` 实现数据变更自动刷新，无需手动通知 UI |
| **关注点分离** | 业务逻辑集中在 Provider 中，UI 层仅负责渲染与交互，代码结构清晰 |
| **可维护性** | 单一数据源，避免状态分散导致的一致性问题；便于扩展和测试 |
| **生态成熟** | Provider 是 Flutter 社区最流行的状态管理库之一，文档丰富 |

### 注入方式

在 `main.dart` 的 `WalletBaoApp` 根部注入：

```dart
ChangeNotifierProvider(
  create: (_) => WalletProvider(),
  child: MaterialApp(...),
)
```

---

## 5. 核心业务逻辑说明

### 5.1 余额更新机制

**初始余额**直接由 `MockTransactionService.initialBalance` 设定为 **¥8,888.88**，**不累加初始交易记录**。这样做的原因是：

- 初始交易记录用于展示历史流水（覆盖最近 10 天）；
- 若再根据流水重算余额，会导致余额与用户直觉不符；
- 因此采用 **「设定固定初始余额 + 每次操作直接增减」** 的方案。

```dart
// wallet_provider.dart
double _balance = MockTransactionService.initialBalance; // 8888.88

// 初始化时直接赋值
void _initData() {
  _transactions.addAll(MockTransactionService.generateInitialTransactions());
  _bankCards.addAll(MockBankService.initialBankCards);
  _balance = MockTransactionService.initialBalance; // 保持 8888.88
  notifyListeners();
}
```

**每次业务操作后的余额变化：**

```
充值 (deposit)   → _balance += amount
提现 (withdraw)  → _balance -= amount      // 手续费¥2从提现金额中扣除，不从余额额外扣
转账 (transfer)  → _balance -= amount
收款 (receiveTransfer) → _balance += amount
```

**提现手续费规则：**
- 固定手续费 ¥2.00；
- 手续费不从余额额外扣除，而是从提现金额中扣除；
- 实际到账金额 = 提现金额 − 手续费；
- 例：提现 ¥100，余额减 ¥100，实际到账 ¥98，交易备注显示「到账¥98.00，手续费¥2.00」。

### 5.2 交易记录如何生成与记录

所有业务操作（deposit / withdraw / transfer / receiveTransfer）均遵循统一模式：

```dart
bool deposit({required double amount, required BankCard card}) {
  if (amount <= 0) return false;          // ① 校验
  _balance += amount;                     // ② 直接修改余额

  final tx = Transaction(                 // ③ 构造交易对象
    id: _generateId('tx_'),               // 基于时间戳生成唯一ID
    type: TransactionType.deposit,
    description: '充值成功',
    amount: amount,
    date: DateTime.now(),
    status: '成功',
    bankName: '${card.bankName}(*${card.lastFourDigits})',
  );

  _transactions.add(tx);                  // ④ 加入流水
  notifyListeners();                     // ⑤ 通知所有监听者刷新
  return true;
}
```

**交易记录的关键字段：**

| 字段 | 说明 |
|------|------|
| `id` | 唯一标识，格式 `tx_{timestamp}` |
| `type` | `TransactionType` 枚举：deposit / withdraw / transferOut / transferIn |
| `amount` | 交易金额（始终为正数，方向由 `type` 决定） |
| `date` | 交易时间，`DateTime.now()` |
| `status` | `'成功'` / `'失败'` / `'处理中'` |
| `bankName` | 关联银行卡信息（存/提） |
| `counterparty` | 交易对手（转账） |
| `note` | 备注信息 |

**响应式刷新范围：**

调用 `notifyListeners()` 后，所有通过 `context.watch<WalletProvider>()` 订阅该 Provider 的 Widget 都会自动重建，包括：

- 首页余额卡片、趋势图、最近交易列表
- 交易记录页的完整列表
- 存款/提现页面的余额显示
- 银行卡管理页

### 5.3 输入校验规则

| 场景 | 校验规则 |
|------|----------|
| 金额输入 | 仅允许数字和小数点，最多 2 位小数（`AmountInputFormatter`） |
| 存款 | 金额 > 0，校验所选银行卡 |
| 提现 | 金额 > 0，金额 ≤ 余额，手续费固定 ¥2 |
| 转账 | 金额 > 0，金额 ≤ 余额，收款人非空 |
| 新增银行卡 | 开户行非空、卡号 ≥ 16 位、姓名非空、有效期 MM/YY 且未过期、CVV = 3 位数字 |

### 5.4 用户反馈机制

```
用户点击「确认」
       │
       ▼
  显示 Loading 对话框（禁用 dismiss）
       │
       ▼
  调用 Provider 业务方法
       │
       ▼
  关闭 Loading → 显示 Result Dialog（成功/失败图标 + 描述）
       │
       ▼
  用户点击「完成」→ 返回上一页
       │
       ▼
  所有页面自动响应式刷新
```

---

## 6. 项目结构

```
wallet_bao/
├── lib/
│   ├── main.dart                         # 应用入口 + 主界面 + 底部 Tab 导航
│   ├── app_constants.dart                # 全局 ScaffoldMessenger Key
│   ├── theme/
│   │   └── app_theme.dart                # 主题、颜色、文字样式
│   ├── models/                           # 数据模型层
│   │   ├── transaction.dart              # 交易模型 + TransactionType 枚举
│   │   └── bank_card.dart                # 银行卡模型
│   ├── providers/                        # 状态管理层
│   │   └── wallet_provider.dart          # WalletProvider（ChangeNotifier）
│   ├── services/                         # 数据服务层（Mock）
│   │   ├── mock_bank_service.dart         # 银行卡初始数据
│   │   └── mock_transaction_service.dart # 初始余额 + 初始交易流水
│   ├── widgets/                          # 公共组件层（复用）
│   │   ├── amount_input_field.dart       # 金额输入框（含快捷金额/错误提示）
│   │   ├── balance_display.dart          # 余额展示组件
│   │   ├── card_selector.dart            # 银行卡选择器
│   │   ├── input_formatters.dart         # 输入格式化器（金额/卡号）
│   │   ├── bank_card_widget.dart         # 银行卡卡片
│   │   ├── transaction_tile.dart         # 交易列表项
│   │   ├── trend_chart.dart              # 收支双折线趋势图
│   │   └── app_dialogs.dart              # 通用对话框（确认/结果/加载）
│   └── screens/                          # 页面层
│       ├── home_screen.dart               # 首页 Dashboard
│       ├── deposit_screen.dart           # 存款页
│       ├── withdraw_screen.dart          # 提款页
│       ├── transfer_screen.dart          # 转账页
│       ├── transactions_screen.dart      # 交易记录页
│       ├── transaction_detail_screen.dart # 交易详情页
│       ├── bank_cards_screen.dart         # 银行卡管理页
│       └── add_bank_card_screen.dart     # 添加银行卡页
├── assets/
│   └── images/                           # 图片资源（截图目录）
├── test/
│   └── widget_test.dart
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

**分层说明：**

| 层 | 目录 | 职责 |
|----|------|------|
| Model | `models/` | 纯数据结构，无业务逻辑，支持序列化 |
| Service | `services/` | 提供 Mock 初始数据，模拟后端返回 |
| Provider | `providers/` | 封装业务逻辑，维护全局状态 |
| Widget | `widgets/` | 可复用 UI 组件，消除页面间重复代码 |
| Screen | `screens/` | 页面级组件，组合 Widget + Provider |

---

## 7. 截图

### 7.1 首页 Dashboard

<p align="center">
  <img src="assets/images/home.png" width="280" alt="首页" />
  <img src="assets/images/home2.png" width="280" alt="首页详情" />
</p>

- 顶部用户信息栏（头像、欢迎语）
- 余额卡片（¥ 8,888.88，带「眼睛」图标切换可见性）
- 4 个快捷操作入口（存款、提款、转账、收款）
- 近 7 天收支双折线趋势图表
- 最近 5 条交易记录列表

### 7.2 余额变化

<p align="center">
  <img src="assets/images/home_balance_changed.png" width="280" alt="余额变化" />
</p>

充值完成后返回首页，余额与交易记录自动刷新。

### 7.3 存款操作流程

<p align="center">
  <img src="assets/images/deposit.png" width="280" alt="存款页" />
  <img src="assets/images/deposit_alert.png" width="280" alt="确认弹窗" />
  <img src="assets/images/deposit_success.png" width="280" alt="成功弹窗" />
</p>

1. **首页** → 点击「存款」快捷入口
2. **存款页** → 选择银行卡 + 输入充值金额（或点击快捷金额）
3. **确认对话框** → 显示完整操作信息
4. **Loading 对话框** → 短暂加载
5. **成功结果对话框** → 绿色 ✓ 图标 + 成功提示
6. **返回首页** → 余额自动更新 + 新增交易记录可见 + 图表实时刷新

---

## 8. API 交互 Sequence Diagram

由于项目使用 Mock 数据，Provider 同时承担「数据层 + 业务层」的角色。以下以 **存款** 为例，展示从用户点击到 UI 刷新的完整交互时序。

### 8.1 存款（Deposit）交互时序

```mermaid
sequenceDiagram
    actor User as 用户
    participant Screen as DepositScreen
    participant Provider as WalletProvider
    participant Service as MockTransactionService
    Note over User: 进入存款页
    User->>Screen: 点击「存款」入口
    Screen->>Provider: context.watch<WalletProvider>()
    Provider-->>Screen: 返回余额、银行卡列表
    Screen-->>User: 渲染余额 + 银行卡选择器 + 金额输入框
    User->>Screen: 选择银行卡 + 输入金额
    User->>Screen: 点击「确认存款」
    Screen->>Screen: 显示 Loading Dialog
    Screen->>Provider: deposit(amount, card)
    Provider->>Service: generateInitialTransactions()(初始)
    Provider->>Provider: 校验 amount > 0
    Provider->>Provider: _balance += amount
    Provider->>Provider: 构造 Transaction 对象
    Provider->>Provider: _transactions.add(tx)
    Provider->>Provider: notifyListeners()
    Provider-->>Screen: return true
    Screen->>Screen: 关闭 Loading → 显示 Result Dialog
    Screen-->>User: 显示「存款成功 ✓」
    User->>Screen: 点击「完成」
    Screen->>Screen: Navigator.pop(context)
    Note over Screen: 首页自动刷新：<br/>余额增加、<br/>新增交易出现在列表、<br/>趋势图数据更新
```

### 8.2 提现（Withdraw）交互时序（含手续费）

```mermaid
sequenceDiagram
    actor User as 用户
    participant Screen as WithdrawScreen
    participant Provider as WalletProvider

    User->>Screen: 输入提现金额（如 ¥100）
    Screen->>Screen: 实时计算 net = 100 - 2 = 98
    Screen-->>User: 显示「实际到账 ¥98.00」
    User->>Screen: 点击「全部提现」
    Screen->>Provider: context.watch<WalletProvider>()
    Provider-->>Screen: balance = 8888.88
    Screen->>Screen: _amountController.text = '8888.88'
    User->>Screen: 点击「确认提现」
    Screen->>Screen: 显示 Loading Dialog
    Screen->>Provider: withdraw(amount: 8888.88, card)
    Provider->>Provider: 校验 amount > 0 ✓
    Provider->>Provider: 校验 amount <= balance ✓
    Provider->>Provider: _balance -= 8888.88 → 0.00
    Provider->>Provider: 构造 Transaction(amount: 8888.88, note: '到账¥8886.88，手续费¥2.00')
    Provider->>Provider: notifyListeners()
    Provider-->>Screen: return true
    Screen->>Screen: 关闭 Loading → 显示成功 Dialog
    Screen-->>User: 显示「提现成功 ✓，到账 ¥8886.88」
```

### 8.3 转账（Transfer）交互时序

```mermaid
sequenceDiagram
    actor User as 用户
    participant Screen as TransferScreen
    participant Provider as WalletProvider

    User->>Screen: 输入收款人（如「李四」）
    Screen->>Screen: 显示「已验证用户」
    User->>Screen: 输入转账金额（如 ¥200）
    User->>Screen: 点击「确认转账」
    Screen->>Screen: 显示 Confirm Dialog
    User->>Screen: 点击「确认」
    Screen->>Screen: 显示 Loading Dialog
    Screen->>Provider: transfer(amount: 200, counterparty: '李四', note: '')
    Provider->>Provider: 校验 amount > 0 ✓
    Provider->>Provider: 校验 amount <= balance ✓
    Provider->>Provider: 校验 counterparty 非空 ✓
    Provider->>Provider: _balance -= 200 → 8688.88
    Provider->>Provider: 构造 Transaction(type: transferOut, description: '转账给李四')
    Provider->>Provider: notifyListeners()
    Provider-->>Screen: return true
    Screen->>Screen: 关闭 Loading → 显示成功 Dialog
    Screen-->>User: 显示「转账成功 ✓」
```

### 8.4 响应式刷新流程

```mermaid
sequenceDiagram
    participant Provider as WalletProvider
    participant Home as HomeScreen
    participant Tx as TransactionsScreen
    participant Chart as TrendChart

    Provider->>Provider: notifyListeners()
    Provider-->>Home: context.watch 触发重建
    Home->>Home: 余额卡片刷新
    Home->>Home: 最近交易列表新增
    Home->>Chart: getDailyTrend() 返回新数据
    Chart->>Chart: 双折线图重绘
    Provider-->>Tx: context.watch 触发重建
    Tx->>Tx: 交易列表新增记录
```

---

## 9. 设计思路文档

### 9.1 整体设计理念

钱包宝的设计遵循 **「安全感优先、操作路径最短、反馈即时明确」** 的金融 App 设计原则。

#### 安全感设计
- **深蓝主色调**（`Color(0xFF1A237E)`）：传达专业、稳定、可信赖的品牌气质
- **卡片式布局**：信息层级清晰，关键数据（余额）独立聚焦
- **颜色语义化**：
  - 亮绿 `Color(0xFF00C853)` 表示收入 / 成功
  - 亮红 `Color(0xFFFF5252)` 表示支出 / 警告
  - 灰色 `Color(0xFFBDBDBD)` 表示辅助 / 次要信息
- **金额实时格式化**：输入过程中即限制小数位，避免误操作
- **二次确认**：所有资金相关操作（存/取/转）均需确认对话框

#### 交互体验
- **Loading → Result Dialog** 两段式反馈：防止用户不确定操作结果
- **快捷金额**：存款页提供 100/500/1000 三档快捷选择
- **「全部提现」**：提现页一键填充余额到输入框
- **金额变化实时预览**：提现页即时显示到账金额（扣除手续费）
- **空态友好**：无银行卡时显示空态提示，而非空白
- **图表长按**：趋势图支持长按查看具体日期数值

### 9.2 架构设计

#### 分层架构

```
┌─────────────────────────────────────────────┐
│  UI Layer          screens/                 │
│  (Page-level Widgets)                        │
├─────────────────────────────────────────────┤
│  Widget Layer      widgets/                 │
│  (Reusable Components)                       │
├─────────────────────────────────────────────┤
│  Provider Layer    providers/               │
│  (Business Logic + State)                    │
├─────────────────────────────────────────────┤
│  Service Layer     services/                │
│  (Mock Data Providers)                       │
├─────────────────────────────────────────────┤
│  Model Layer       models/                  │
│  (Data Structures)                           │
└─────────────────────────────────────────────┘
```

#### 职责分离原则
- **Models**：纯数据结构，不包含业务逻辑
- **Services**：仅提供初始 Mock 数据，不维护状态
- **Providers**：唯一的状态持有者，所有业务方法集中于此
- **Widgets**：纯 UI 组件，通过参数接收数据，通过回调通知事件
- **Screens**：页面级容器，组合 Widget + Provider，处理导航与页面生命周期

#### 状态管理选择
选择 Provider 而非其他方案（如 BLoC、Riverpod、GetX）的原因：

| 方案 | 优点 | 缺点 | 适用性 |
|------|------|------|--------|
| **Provider** | 官方推荐、API 简单、学习曲线平缓 | 复杂场景下灵活性略逊 | ✅ 中小型项目首选 |
| BLoC/Cubit | 强类型、事件驱动、可测试 | 代码量较大、学习成本高 | 复杂业务场景 |
| Riverpod | Provider 升级版、更灵活 | 需要额外学习成本 | 中大型项目 |
| GetX | 一站式方案、极简 | 侵入性强、不符合 Flutter 习惯 | 快速原型 |

本项目业务逻辑集中、复杂度适中，Provider 完全胜任且易于展示。

### 9.3 数据流设计

#### 单向数据流

```
用户操作 → UI 事件 → Provider 业务方法 → 状态变更 → notifyListeners() → UI 重建
```

避免双向绑定带来的不确定性，所有数据变更必须经由 Provider。

#### Getter 暴露不可变视图

```dart
// 返回 List.unmodifiable 防止外部直接修改交易列表
List<Transaction> get transactions => List.unmodifiable(_transactions);
List<BankCard> get bankCards => List.unmodifiable(_bankCards);
```

外部只能通过 Provider 暴露的业务方法（deposit / withdraw / transfer 等）修改状态，确保数据一致性。

### 9.4 组件复用设计

通过公共组件消除 4 个页面间的重复代码：

| 公共组件 | 复用页面 | 作用 |
|---------|----------|------|
| `AmountInputField` | 存款 / 提现 / 转账 | 统一金额输入 UI |
| `BalanceDisplay` | 存款 / 提现 / 转账 | 统一余额展示卡片 |
| `CardSelector` | 存款 / 提现 | 统一银行卡选择器 |
| `AppDialogs` | 所有操作页 | 统一确认 / 结果 / 加载对话框 |
| `AmountInputFormatter` | 所有含金额输入的页面 | 统一金额格式化 |

### 9.5 手续费业务规则

```
提现金额（用户输入）
    │
    ├── 余额扣减：_balance -= amount
    │   （余额减少额 = 用户输入金额）
    │
    ├── 手续费：固定 ¥2.00
    │   （从提现金额中扣除，不从余额额外扣除）
    │
    └── 实际到账：amount − 2.00
        （显示在交易备注中）
```

**设计考量：**
- 用户感知明确：输入多少、扣多少、到账多少，三者关系清晰
- 不做额外隐藏扣费，符合金融 App 透明原则
- 「全部提现」时，用户看到的是完整余额，明确知道将扣除 ¥2 手续费

### 9.6 数据初始化策略

```dart
void _initData() {
  _transactions.addAll(MockTransactionService.generateInitialTransactions());
  _bankCards.addAll(MockBankService.initialBankCards);
  _balance = MockTransactionService.initialBalance; // 8888.88
  notifyListeners();
}
```

**不重算余额的理由：**
- 初始交易是历史流水，不应影响当前余额；
- 若基于流水重算，需要确保初始流水的净额恰好等于设定余额，增加维护成本；
- 固定初始余额 + 操作直接增减的方案更直观、更稳定。

---

## 10. 技术栈

| 项目 | 版本 |
|------|------|
| Flutter | 3.22+ |
| Dart | 3.4+ |
| Provider | 6.1.2 |
| intl | 0.19.0 |
| flutter_lints | 4.0.0 |

---

## 11. 假设与决策

| 序号 | 决策项 | 说明 |
|------|--------|------|
| 1 | 不实现真实支付 | 所有操作均为 Mock，不涉及真实扣款 |
| 2 | 固定手续费 | 提现手续费固定 ¥2.00，可在 `WalletProvider.withdraw()` 中修改 |
| 3 | 单次充值上限 | ¥50,000（可在 DepositScreen 中调整） |
| 4 | 转账收款人验证 | 任何非空输入视为「用户存在」，仅做 Mock 级校验 |
| 5 | 卡号验证 | 仅校验位数（≥16 位），不做 Luhn 算法校验 |
| 6 | 有效期验证 | MM/YY 格式，年份范围 24–30，且未过期 |
| 7 | 初始余额 | ¥8,888.88，不累加初始交易流水 |
| 8 | 操作反馈 | 使用 **Dialog** 替代 SnackBar，确保返回上一页后仍可查看结果 |
| 9 | 时间戳生成 | 所有交易时间使用 `DateTime.now()`，不会出现未来时间 |

---

## 12. License

MIT License
