import 'package:flutter/material.dart';
import '../../models/calculation_history.dart';

/// 历史记录组件 - 亮色主题 + 响应式
class HistoryWidget extends StatelessWidget {
  final List<CalculationRecord> records;
  final Function(CalculationRecord) onRecordTap;
  final Function(int) onRecordDelete;
  final VoidCallback onClearAll;
  final bool isExpanded;

  const HistoryWidget({
    super.key,
    required this.records,
    required this.onRecordTap,
    required this.onRecordDelete,
    required this.onClearAll,
    this.isExpanded = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isExpanded) {
      return const SizedBox.shrink();
    }

    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题栏
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: const BoxDecoration(
              color: Color(0xFFF8F8F8),
              border: Border(
                bottom: BorderSide(color: Color(0xFFEEEEEE), width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.history,
                      color: Color(0xFF666666),
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '历史记录 (${records.length})',
                      style: const TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (records.isNotEmpty)
                  TextButton(
                    onPressed: onClearAll,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      '清空',
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
              ],
            ),
          ),
          
          // 历史记录列表
          Expanded(
            child: records.isEmpty
                ? const Center(
                    child: Text(
                      '暂无计算历史',
                      style: TextStyle(color: Color(0xFF999999), fontSize: 14),
                    ),
                  )
                : ListView.builder(
                    itemCount: records.length,
                    itemBuilder: (context, index) {
                      final record = records[index];
                      return _HistoryItem(
                        record: record,
                        onTap: () => onRecordTap(record),
                        onDelete: () => onRecordDelete(index),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// 单条历史记录
class _HistoryItem extends StatelessWidget {
  final CalculationRecord record;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _HistoryItem({
    required this.record,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onLongPress: onDelete,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Color(0xFFEEEEEE), width: 0.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 表达式
            Text(
              record.expression,
              style: const TextStyle(
                color: Color(0xFF666666),
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            // 结果
            Text(
              '= ${record.result}',
              style: const TextStyle(
                color: Color(0xFF333333),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
