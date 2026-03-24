import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../presenters/calculator_presenter.dart';
import 'widgets/display_widget.dart';
import 'widgets/button_widget.dart';
import 'widgets/history_widget.dart';

/// 计算器主界面 - 响应式设计
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CalculatorPresenter>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;
            final screenWidth = constraints.maxWidth;
            
            // 判断是否为横屏
            final isLandscape = screenWidth > screenHeight;
            
            return Consumer<CalculatorPresenter>(
              builder: (context, presenter, child) {
                if (isLandscape) {
                  // 横屏：左侧历史记录，右侧计算器
                  return Row(
                    children: [
                      // 左侧：历史记录
                      Expanded(
                        flex: 3,
                        child: HistoryWidget(
                          records: presenter.historyRecords,
                          isExpanded: presenter.showHistory,
                          onRecordTap: presenter.restoreFromHistory,
                          onRecordDelete: presenter.deleteHistoryRecord,
                          onClearAll: presenter.clearHistory,
                        ),
                      ),
                      
                      // 右侧：计算器
                      Expanded(
                        flex: 7,
                        child: Column(
                          children: [
                            // 显示区
                            Expanded(
                              flex: 2,
                              child: DisplayWidget(
                                expression: presenter.expression,
                                result: presenter.result,
                                angleMode: presenter.angleModeText,
                              ),
                            ),
                            
                            // 按钮区
                            Expanded(
                              flex: 5,
                              child: ButtonWidget(
                                onButtonPressed: presenter.onButtonPressed,
                                isScientificMode: presenter.isScientificMode,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                } else {
                  // 竖屏：上边历史记录，下边计算器
                  return Column(
                    children: [
                      // 上面：历史记录
                      Expanded(
                        flex: 35,
                        child: HistoryWidget(
                          records: presenter.historyRecords,
                          isExpanded: presenter.showHistory,
                          onRecordTap: presenter.restoreFromHistory,
                          onRecordDelete: presenter.deleteHistoryRecord,
                          onClearAll: presenter.clearHistory,
                        ),
                      ),
                      
                      // 下面：计算器
                      Expanded(
                        flex: 65,
                        child: Column(
                          children: [
                            // 显示区
                            Expanded(
                              flex: 2,
                              child: DisplayWidget(
                                expression: presenter.expression,
                                result: presenter.result,
                                angleMode: presenter.angleModeText,
                              ),
                            ),
                            
                            // 按钮区
                            Expanded(
                              flex: 5,
                              child: ButtonWidget(
                                onButtonPressed: presenter.onButtonPressed,
                                isScientificMode: presenter.isScientificMode,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}
