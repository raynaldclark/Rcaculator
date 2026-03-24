import 'package:flutter/material.dart';

/// 按钮类型
enum ButtonType {
  number,    // 数字
  operator,  // 操作符
  function,  // 函数（马卡龙色）
  action,    // 动作（清除、等号）
}

/// 计算器按钮 - 3D 立体风格 + 响应式
class CalculatorButton extends StatelessWidget {
  final String text;
  final ButtonType type;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.type,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // 配色方案 - 亮色主题 + 马卡龙色
    Color backgroundColor;
    Color textColor;
    List<BoxShadow> shadows;

    switch (type) {
      case ButtonType.number:
        // 数字键 - 浅灰色，带轻微立体感
        backgroundColor = Colors.white;
        textColor = const Color(0xFF333333);
        shadows = [
          BoxShadow(
            color: Colors.grey.shade300,
            offset: const Offset(0, 3),
            blurRadius: 0,
          ),
        ];
        break;
      case ButtonType.operator:
        // 操作符 - 橙色马卡龙
        backgroundColor = const Color(0xFFFF9F43);
        textColor = Colors.white;
        shadows = [
          BoxShadow(
            color: const Color(0xFFFF9F43).withValues(alpha: 0.5),
            offset: const Offset(0, 3),
            blurRadius: 0,
          ),
        ];
        break;
      case ButtonType.function:
        // 函数键 - 马卡龙色系（粉、蓝、绿、紫）
        backgroundColor = _getMacaronColor(text);
        textColor = Colors.white;
        shadows = [
          BoxShadow(
            color: _getMacaronColor(text).withValues(alpha: 0.5),
            offset: const Offset(0, 3),
            blurRadius: 0,
          ),
        ];
        break;
      case ButtonType.action:
        // 动作键 - 灰色
        backgroundColor = const Color(0xFFE0E0E0);
        textColor = const Color(0xFF666666);
        shadows = [
          BoxShadow(
            color: Colors.grey.shade300,
            offset: const Offset(0, 3),
            blurRadius: 0,
          ),
        ];
        break;
    }

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
      shadowColor: shadows[0].color,
      elevation: 0,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                backgroundColor,
                backgroundColor.withValues(alpha: 0.9),
              ],
            ),
            boxShadow: shadows,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 获取马卡龙配色
  Color _getMacaronColor(String text) {
    switch (text) {
      case 'sin':
      case 'cos':
      case 'tan':
        // 粉色马卡龙
        return const Color(0xFFFFB6C1);
      case 'log':
      case 'ln':
        // 蓝色马卡龙
        return const Color(0xFF87CEEB);
      case '√':
      case '^':
        // 绿色马卡龙
        return const Color(0xFF98D8C8);
      case 'π':
      case 'e':
        // 紫色马卡龙
        return const Color(0xFFDDA0DD);
      case '!':
        // 黄色马卡龙
        return const Color(0xFFFFD700);
      case 'DEG':
      case 'RAD':
        // 青色马卡龙
        return const Color(0xFFAFEEEE);
      default:
        return const Color(0xFFB0C4DE);
    }
  }
}

/// 计算器按钮网格 - 响应式
class ButtonWidget extends StatelessWidget {
  final Function(String) onButtonPressed;
  final bool isScientificMode;

  const ButtonWidget({
    super.key,
    required this.onButtonPressed,
    this.isScientificMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: Color(0xFFF5F5F5),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              // 科学函数行（如果启用）
              if (isScientificMode) ...[
                Expanded(child: _buildScientificRow()),
                const SizedBox(height: 4),
              ],
              
              // 主按钮区
              Expanded(child: _buildMainButtons()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildScientificRow() {
    return Row(
      children: [
        _buildSciButton('sin'),
        _buildSciButton('cos'),
        _buildSciButton('tan'),
        _buildSciButton('log'),
        _buildSciButton('ln'),
        _buildSciButton('√'),
        _buildSciButton('^'),
        _buildSciButton('π'),
      ],
    );
  }

  Widget _buildSciButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: CalculatorButton(
          text: text,
          type: ButtonType.function,
          onPressed: () => onButtonPressed(text),
        ),
      ),
    );
  }

  Widget _buildMainButtons() {
    return Column(
      children: [
        // 第一行
        Expanded(child: _buildButtonRow([
          _ButtonData('C', ButtonType.action),
          _ButtonData('⌫', ButtonType.action),
          _ButtonData('(', ButtonType.operator),
          _ButtonData(')', ButtonType.operator),
          _ButtonData('÷', ButtonType.operator),
        ])),
        const SizedBox(height: 4),
        
        // 第二行
        Expanded(child: _buildButtonRow([
          _ButtonData('7', ButtonType.number),
          _ButtonData('8', ButtonType.number),
          _ButtonData('9', ButtonType.number),
          _ButtonData('×', ButtonType.operator),
          _ButtonData('DEG', ButtonType.function),
        ])),
        const SizedBox(height: 4),
        
        // 第三行
        Expanded(child: _buildButtonRow([
          _ButtonData('4', ButtonType.number),
          _ButtonData('5', ButtonType.number),
          _ButtonData('6', ButtonType.number),
          _ButtonData('-', ButtonType.operator),
          _ButtonData('⌨', ButtonType.action),
        ])),
        const SizedBox(height: 4),
        
        // 第四行
        Expanded(child: _buildButtonRow([
          _ButtonData('1', ButtonType.number),
          _ButtonData('2', ButtonType.number),
          _ButtonData('3', ButtonType.number),
          _ButtonData('+', ButtonType.operator),
          _ButtonData('📜', ButtonType.action),
        ])),
        const SizedBox(height: 4),
        
        // 第五行
        Expanded(child: _buildButtonRow([
          _ButtonData('0', ButtonType.number),
          _ButtonData('.', ButtonType.number),
          _ButtonData('=', ButtonType.operator),
          _ButtonData('%', ButtonType.operator),
          _ButtonData('!', ButtonType.function),
        ])),
      ],
    );
  }

  Widget _buildButtonRow(List<_ButtonData> buttons) {
    return Row(
      children: buttons.map((btn) => Expanded(child: Padding(
        padding: const EdgeInsets.all(2),
        child: CalculatorButton(
          text: btn.text,
          type: btn.type,
          onPressed: () => onButtonPressed(btn.text),
        ),
      ))).toList(),
    );
  }
}

/// 按钮数据
class _ButtonData {
  final String text;
  final ButtonType type;
  
  _ButtonData(this.text, this.type);
}
