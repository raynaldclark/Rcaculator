import 'package:flutter/foundation.dart';
import '../models/calculation_history.dart';
import '../utils/expression_evaluator.dart';

/// 计算器状态管理器
class CalculatorPresenter extends ChangeNotifier {
  final ExpressionEvaluator _evaluator = ExpressionEvaluator();
  final CalculationHistory _history = CalculationHistory();
  
  String _expression = '';      // 当前表达式
  String _result = '';           // 当前结果
  bool _isScientificMode = false; // 科学计算器模式
  bool _showHistory = true;     // 是否显示历史记录
  bool _historyLoaded = false;
  
  // Getters
  String get expression => _expression;
  String get result => _result;
  bool get isScientificMode => _isScientificMode;
  bool get showHistory => _showHistory;
  AngleMode get angleMode => _evaluator.angleMode;
  String get angleModeText => _evaluator.angleMode == AngleMode.degree ? 'DEG' : 'RAD';
  List<CalculationRecord> get historyRecords => _history.records;
  int get historyCount => _history.count;

  /// 初始化
  Future<void> init() async {
    if (!_historyLoaded) {
      await _history.load();
      _historyLoaded = true;
      notifyListeners();
    }
  }

  /// 按键处理
  void onButtonPressed(String key) {
    switch (key) {
      case 'C':
        _clear();
        break;
      case '⌫':
        _backspace();
        break;
      case '=':
        _calculate();
        break;
      case 'DEG':
      case 'RAD':
        _toggleAngleMode();
        break;
      case '⌨':
        _toggleScientificMode();
        break;
      case '📜':
        _toggleHistory();
        break;
      default:
        _appendToExpression(key);
    }
    notifyListeners();
  }

  /// 清除
  void _clear() {
    _expression = '';
    _result = '';
  }

  /// 退格
  void _backspace() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
      _result = '';
    }
  }

  /// 计算
  void _calculate() {
    if (_expression.isEmpty) return;
    
    final result = _evaluator.evaluate(_expression);
    
    if (result != 'Error') {
      _result = result;
      // 保存到历史
      _history.addRecord(_expression, _result);
    } else {
      _result = 'Error';
    }
  }

  /// 追加表达式
  void _appendToExpression(String value) {
    _expression += value;
  }

  /// 切换角度模式
  void _toggleAngleMode() {
    _evaluator.toggleAngleMode();
  }

  /// 切换科学模式
  void _toggleScientificMode() {
    _isScientificMode = !_isScientificMode;
  }

  /// 切换历史显示
  void _toggleHistory() {
    _showHistory = !_showHistory;
  }

  /// 从历史恢复
  void restoreFromHistory(CalculationRecord record) {
    _expression = record.result;
    _result = '';
    notifyListeners();
  }

  /// 删除历史记录
  Future<void> deleteHistoryRecord(int index) async {
    await _history.deleteRecord(index);
    notifyListeners();
  }

  /// 清空历史
  Future<void> clearHistory() async {
    await _history.clearAll();
    notifyListeners();
  }
}
