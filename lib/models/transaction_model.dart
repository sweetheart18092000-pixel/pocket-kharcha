import 'package:material_ui/material_ui.dart';

enum TransactionType { expense, income }

class ExpenseCategory {
  final String id;
  final String label;
  final IconData icon;
  final Color color;
  final TransactionType type;

  const ExpenseCategory({
    required this.id,
    required this.label,
    required this.icon,
    required this.color,
    required this.type,
  });

  static const List<ExpenseCategory> expenseCategories = [
    ExpenseCategory(
      id: 'food',
      label: 'Food & Tea',
      icon: Icons.restaurant_rounded,
      color: Color(0xFFEF6C00),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'groceries',
      label: 'Groceries',
      icon: Icons.shopping_basket_rounded,
      color: Color(0xFF2E7D32),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'transport',
      label: 'Transport',
      icon: Icons.directions_car_rounded,
      color: Color(0xFF1565C0),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'bills',
      label: 'Bills & Mobile',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFC62828),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'shopping',
      label: 'Shopping',
      icon: Icons.shopping_bag_rounded,
      color: Color(0xFF8E24AA),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'health',
      label: 'Health',
      icon: Icons.medical_services_rounded,
      color: Color(0xFF00838F),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'education',
      label: 'Education',
      icon: Icons.school_rounded,
      color: Color(0xFF3949AB),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'home',
      label: 'Rent & Home',
      icon: Icons.home_rounded,
      color: Color(0xFF6D4C41),
      type: TransactionType.expense,
    ),
    ExpenseCategory(
      id: 'other_expense',
      label: 'Other',
      icon: Icons.category_rounded,
      color: Color(0xFF546E7A),
      type: TransactionType.expense,
    ),
  ];

  static const List<ExpenseCategory> incomeCategories = [
    ExpenseCategory(
      id: 'salary',
      label: 'Salary',
      icon: Icons.payments_rounded,
      color: Color(0xFF00897B),
      type: TransactionType.income,
    ),
    ExpenseCategory(
      id: 'freelance',
      label: 'Freelance',
      icon: Icons.laptop_mac_rounded,
      color: Color(0xFF1E88E5),
      type: TransactionType.income,
    ),
    ExpenseCategory(
      id: 'business',
      label: 'Business',
      icon: Icons.storefront_rounded,
      color: Color(0xFF43A047),
      type: TransactionType.income,
    ),
    ExpenseCategory(
      id: 'gift',
      label: 'Gift / Bonus',
      icon: Icons.card_giftcard_rounded,
      color: Color(0xFFFB8C00),
      type: TransactionType.income,
    ),
    ExpenseCategory(
      id: 'other_income',
      label: 'Other Income',
      icon: Icons.account_balance_wallet_rounded,
      color: Color(0xFF5E35B1),
      type: TransactionType.income,
    ),
  ];

  static List<ExpenseCategory> forType(TransactionType type) {
    return type == TransactionType.expense
        ? expenseCategories
        : incomeCategories;
  }

  static ExpenseCategory findById(String id, TransactionType type) {
    final list = forType(type);
    return list.firstWhere(
      (c) => c.id == id,
      orElse: () => list.last,
    );
  }
}

class CurrencyOption {
  final String code;
  final String symbol;
  final String name;

  const CurrencyOption({
    required this.code,
    required this.symbol,
    required this.name,
  });

  static const List<CurrencyOption> all = [
    CurrencyOption(code: 'PKR', symbol: 'Rs ', name: 'Pakistani Rupee (Rs)'),
    CurrencyOption(code: 'INR', symbol: '₹', name: 'Indian Rupee (₹)'),
    CurrencyOption(code: 'USD', symbol: '\$', name: 'US Dollar (\$)'),
    CurrencyOption(code: 'EUR', symbol: '€', name: 'Euro (€)'),
    CurrencyOption(code: 'GBP', symbol: '£', name: 'British Pound (£)'),
    CurrencyOption(code: 'AED', symbol: 'AED ', name: 'UAE Dirham (AED)'),
    CurrencyOption(code: 'SAR', symbol: 'SAR ', name: 'Saudi Riyal (SAR)'),
  ];

  static CurrencyOption findByCode(String code) {
    return all.firstWhere(
      (c) => c.code == code,
      orElse: () => all.first,
    );
  }
}

class ExpenseTransaction {
  final String id;
  final double amount;
  final TransactionType type;
  final String categoryId;
  final String note;
  final DateTime date;

  const ExpenseTransaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.categoryId,
    required this.note,
    required this.date,
  });

  ExpenseCategory get category => ExpenseCategory.findById(categoryId, type);

  Map<String, dynamic> toJson() => {
        'id': id,
        'amount': amount,
        'type': type.name,
        'categoryId': categoryId,
        'note': note,
        'date': date.toIso8601String(),
      };

  factory ExpenseTransaction.fromJson(Map<String, dynamic> json) {
    final typeStr = json['type'] as String? ?? 'expense';
    return ExpenseTransaction(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: typeStr == 'income'
          ? TransactionType.income
          : TransactionType.expense,
      categoryId: json['categoryId'] as String? ?? 'other_expense',
      note: json['note'] as String? ?? '',
      date: DateTime.parse(json['date'] as String),
    );
  }

  ExpenseTransaction copyWith({
    String? id,
    double? amount,
    TransactionType? type,
    String? categoryId,
    String? note,
    DateTime? date,
  }) {
    return ExpenseTransaction(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      note: note ?? this.note,
      date: date ?? this.date,
    );
  }
}
