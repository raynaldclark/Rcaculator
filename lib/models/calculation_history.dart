import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// 单条计算记录
class CalculationRecord {
  final String expression;
  final String result;
  final DateTime timestamp;

  CalculationRecord({
    required this.expression,
    required this.result,
    required this.timestamp,
  });

  /// 从 JSON 恢复
  factory CalculationRecord.fromJson(Map<String, dynamic> json) {
    return CalculationRecord(
      expression: json['expression'] as String,
      result: json['result'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// 转为 JSON
  Map<String, dynamic> toJson() {
    return {
      'expression': expression,
      'result': result,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  @override
  String toString() => '$expression = $result';
}

/// 历史记录管理器
class CalculationHistory {
  static const String _storageKey = 'calculation_history';
  final List<CalculationRecord> _records = [];
  bool _isLoaded = false;

  List<CalculationRecord> get records => List.unmodifiable(_records);
  int get count => _records.length;

  /// 加载历史记录
  Future<void> load() async {
    if (_isLoaded) return;
    
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);
    
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      _records.clear();
      _records.addAll(
        jsonList.map((e) => CalculationRecord.fromJson(e as Map<String, dynamic>))
      );
    }
    
    _isLoaded = true;
  }

  /// 添加记录
  Future<void> addRecord(String expression, String result) async {
    // 避免重复添加相同的记录
    if (_records.isNotEmpty && 
        _records.first.expression == expression && 
        _records.first.result == result) {
      return;
    }

    _records.insert(
      0,
      CalculationRecord(
        expression: expression,
        result: result,
        timestamp: DateTime.now(),
      ),
    );

    // 限制最多保存 100 条
    if (_records.length > 100) {
      _records.removeRange(100, _records.length);
    }

    await _save();
  }

  /// 删除单条记录
  Future<void> deleteRecord(int index) async {
    if (index >= 0 && index < _records.length) {
      _records.removeAt(index);
      await _save();
    }
  }

  /// 清空历史
  Future<void> clearAll() async {
    _records.clear();
    await _save();
  }

  /// 保存到本地存储
  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(
      _records.map((e) => e.toJson()).toList(),
    );
    await prefs.setString(_storageKey, jsonString);
  }
}
