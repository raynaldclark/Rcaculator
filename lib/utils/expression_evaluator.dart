import 'dart:math' as math;
import 'package:math_expressions/math_expressions.dart';

/// 角度模式
enum AngleMode {
  degree, // 度
  radian, // 弧度
}

/// 表达式计算器
class ExpressionEvaluator {
  final Parser _parser = Parser();
  final ContextModel _contextModel = ContextModel();
  
  AngleMode _angleMode = AngleMode.degree;

  AngleMode get angleMode => _angleMode;

  /// 切换角度模式
  void setAngleMode(AngleMode mode) {
    _angleMode = mode;
  }

  /// 切换角度模式
  void toggleAngleMode() {
    _angleMode = _angleMode == AngleMode.degree 
        ? AngleMode.radian 
        : AngleMode.degree;
  }

  /// 计算表达式
  String evaluate(String expression) {
    try {
      // 预处理表达式
      String processed = _preprocess(expression);
      
      if (processed.isEmpty) {
        return '';
      }

      // 解析表达式
      Expression exp = _parser.parse(processed);
      
      // 计算结果
      double result = exp.evaluate(EvaluationType.REAL, _contextModel);
      
      // 处理结果
      if (result.isNaN) {
        return 'Error';
      }
      
      // 格式化结果
      if (result == result.truncateToDouble()) {
        return result.truncate().toString();
      }
      
      // 保留合理精度
      String formatted = result.toStringAsFixed(10);
      // 移除尾随零
      formatted = formatted.replaceAll(RegExp(r'0+$'), '');
      if (formatted.endsWith('.')) {
        formatted = formatted.substring(0, formatted.length - 1);
      }
      
      return formatted;
    } catch (e) {
      return 'Error';
    }
  }

  /// 预处理表达式
  String _preprocess(String expression) {
    String processed = expression;
    
    // 替换常量和函数
    processed = processed.replaceAll('π', '${math.pi}');
    processed = processed.replaceAll('pi', '${math.pi}');
    processed = processed.replaceAll('e', '${math.e}');
    
    // 替换运算符
    processed = processed.replaceAll('×', '*');
    processed = processed.replaceAll('÷', '/');
    processed = processed.replaceAll('^', '^');
    processed = processed.replaceAll('√', 'sqrt');
    processed = processed.replaceAll('%', '/100');
    
    // 处理阶乘
    processed = _handleFactorial(processed);
    
    // 处理三角函数和其他数学函数
    processed = _handleMathFunctions(processed);
    
    return processed;
  }

  /// 处理阶乘
  String _handleFactorial(String expression) {
    // 简单的阶乘处理：n! -> factorial(n)
    final factorialRegex = RegExp(r'(\d+)!');
    return expression.replaceAllMapped(factorialRegex, (match) {
      return 'factorial(${match.group(1)})';
    });
  }

  /// 处理数学函数（三角函数、对数等）
  String _handleMathFunctions(String expression) {
    String processed = expression;
    
    // 处理 sin, cos, tan
    processed = _wrapMathFunction(processed, 'sin', 'sin');
    processed = _wrapMathFunction(processed, 'cos', 'cos');
    processed = _wrapMathFunction(processed, 'tan', 'tan');
    
    // 处理 asin, acos, atan
    processed = _wrapMathFunction(processed, 'asin', 'asin');
    processed = _wrapMathFunction(processed, 'acos', 'acos');
    processed = _wrapMathFunction(processed, 'atan', 'atan');
    
    // 处理对数
    processed = _wrapMathFunction(processed, 'ln', 'ln');
    processed = _wrapMathFunction(processed, 'log', 'log');
    
    // 处理指数
    processed = processed.replaceAll('e^x', 'exp');
    processed = processed.replaceAll('10^x', '10^');
    
    // 处理根号
    processed = _handleSqrt(processed);
    
    return processed;
  }

  /// 包装数学函数（处理角度转弧度）
  String _wrapMathFunction(String expression, String funcName, String replacement) {
    if (_angleMode == AngleMode.degree) {
      // 将角度转换为弧度
      final regex = RegExp('$funcName\\(([^)]+)\\)', caseSensitive: false);
      return expression.replaceAllMapped(regex, (match) {
        return '$replacement(${match.group(1)}*${math.pi}/180)';
      });
    }
    return expression.replaceAll(RegExp(funcName, caseSensitive: false), replacement);
  }

  /// 处理根号
  String _handleSqrt(String expression) {
    // √16 -> sqrt(16)
    // ∛8 -> cbrt(8)
    expression = expression.replaceAll('∛', 'cbrt');
    
    // 处理 n 次根号：√(n,x) -> x^(1/n)
    // 简化处理：只支持平方根
    final sqrtRegex = RegExp(r'sqrt\(([^)]+)\)');
    return expression.replaceAllMapped(sqrtRegex, (match) {
      return '((${match.group(1)})^0.5)';
    });
  }

  /// 验证表达式是否有效
  bool isValidExpression(String expression) {
    try {
      String processed = _preprocess(expression);
      if (processed.isEmpty) return false;
      _parser.parse(processed);
      return true;
    } catch (e) {
      return false;
    }
  }
}
