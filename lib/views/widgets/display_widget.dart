import 'package:flutter/material.dart';

/// 显示组件：表达式和结果 - 亮色主题 + 响应式
class DisplayWidget extends StatelessWidget {
  final String expression;
  final String result;
  final String angleMode;

  const DisplayWidget({
    super.key,
    required this.expression,
    required this.result,
    required this.angleMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x10000000),
            offset: Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // 根据可用高度动态调整
          final isNarrow = constraints.maxHeight < 50;
          final fontSize = isNarrow ? 18.0 : 28.0;
          final resultFontSize = isNarrow ? 14.0 : 20.0;
          
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // 角度模式指示
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F4FD),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    angleMode,
                    style: const TextStyle(
                      color: Color(0xFF007AFF),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              
              // 表达式区域
              Expanded(
                flex: 3,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      expression.isEmpty ? '0' : expression,
                      style: TextStyle(
                        color: const Color(0xFF333333),
                        fontSize: fontSize,
                        fontWeight: FontWeight.w300,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
              ),
              
              // 结果区域
              SizedBox(
                height: isNarrow ? 20 : 28,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    result,
                    style: TextStyle(
                      color: result == 'Error' 
                          ? Colors.red 
                          : const Color(0xFF666666),
                      fontSize: resultFontSize,
                    ),
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
