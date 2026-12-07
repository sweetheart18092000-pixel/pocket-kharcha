import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';

class AppState extends ChangeNotifier {
  static const _txKey = 'pk_transactions_v1';
  static const _budgetKey = 'pk_monthly_budget_v1';
  static const _currencyKey = 'pk_currency_code_v1';
  static const _themeKey = 'pk_theme_mode_v1';

  SharedPreferences? _prefs;
  List<ExpenseTransaction> _transactions = [];
  double _monthlyBudget = 30000;
  String _currencyCode = 'PKR';
  ThemeMode _themeMode = ThemeMode.system;
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;
  List<ExpenseTransaction> get transactions => List.unmodifiable(_transactions);
  double get monthlyBudget => _monthlyBudget;
  CurrencyOption get currency => CurrencyOption.findByCode(_currencyCode);
  ThemeMode get themeMode => _themeMode;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _monthlyBudget = _prefs?.getDouble(_budgetKey) ?? 30000;
    _currencyCode = _prefs?.getString(_currencyKey) ?? 'PKR';

    final themeStr = _prefs?.getString(_themeKey) ?? 'system';
    _themeMode = switch (themeStr) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

    final rawList = _prefs?.getString(_txKey);
    if (rawList != null && rawList.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawList) as List<dynamic>;
        _transactions = decoded
            .map((e) => ExpenseTransaction.fromJson(e as Map<String, dynamic>))
            .toList()
          ..sort((a, b) => b.date.compareTo(a.date));
      } catch (_) {
        _transactions = [];
      }
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> _saveTransactions() async {
    _transactions.sort((a, b) => b.date.compareTo(a.date));
    final encoded = jsonEncode(_transactions.map((e) => e.toJson()).toList());
    await _prefs?.setString(_txKey, encoded);
  }

  Future<void> addTransaction(ExpenseTransaction tx) async {
    _transactions.add(tx);
    await _saveTransactions();
    notifyListeners();
  }

  Future<void> updateTransaction(ExpenseTransaction updated) async {
    final idx = _transactions.indexWhere((t) => t.id == updated.id);
    if (idx != -1) {
      _transactions[idx] = updated;
      await _saveTransactions();
      notifyListeners();
    }
  }

  Future<void> deleteTransaction(String id) async {
    _transactions.removeWhere((t) => t.id == id);
    await _saveTransactions();
    notifyListeners();
  }

  Future<void> setMonthlyBudget(double amount) async {
    _monthlyBudget = amount;
    await _prefs?.setDouble(_budgetKey, amount);
    notifyListeners();
  }

  Future<void> setCurrencyCode(String code) async {
    _currencyCode = code;
    await _prefs?.setString(_currencyKey, code);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _prefs?.setString(_themeKey, mode.name);
    notifyListeners();
  }

  Future<void> clearAllTransactions() async {
    _transactions.clear();
    await _prefs?.remove(_txKey);
    notifyListeners();
  }

  List<ExpenseTransaction> transactionsForMonth(DateTime month) {
    return _transactions.where((t) {
      return t.date.year == month.year && t.date.month == month.month;
    }).toList();
  }

  String formatAmount(double value) {
    final formatter = NumberFormat('#,##0.##');
    return '${currency.symbol}${formatter.format(value)}';
  }

  String generateCsv() {
    final buffer = StringBuffer();
    buffer.writeln('Date,Type,Category,Amount (${currency.code}),Note');
    final dateFmt = DateFormat('yyyy-MM-dd');
    for (final tx in _transactions) {
      final safeNote = tx.note.replaceAll('"', '""');
      buffer.writeln(
        '${dateFmt.format(tx.date)},${tx.type.name},${tx.category.label},${tx.amount.toStringAsFixed(2)},"$safeNote"',
      );
    }
    return buffer.toString();
  }
}
