import 'package:flutter/material.dart';

/// 可拖拽的分隔条
class ResizableDivider extends StatefulWidget {
  final double initialRatio; // 左侧占比 (0.0 - 1.0)
  final Function(double) onRatioChanged;
  final double minRatio; // 最小占比
  final double maxRatio; // 最大占比

  const ResizableDivider({
    super.key,
    this.initialRatio = 0.6,
    required this.onRatioChanged,
    this.minRatio = 0.3,
    this.maxRatio = 0.8,
  });

  @override
  State<ResizableDivider> createState() => _ResizableDividerState();
}

class _ResizableDividerState extends State<ResizableDivider> {
  late double _currentRatio;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _currentRatio = widget.initialRatio;
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.resizeColumn,
      child: GestureDetector(
        onHorizontalDragStart: (_) {
          setState(() {
            _isDragging = true;
          });
        },
        onHorizontalDragUpdate: (details) {
          final RenderBox box = context.findRenderObject() as RenderBox;
          final width = box.size.width;
          
          // 计算新占比
          double delta = details.delta.dx / width;
          double newRatio = _currentRatio + delta;
          
          // 限制范围
          newRatio = newRatio.clamp(widget.minRatio, widget.maxRatio);
          
          setState(() {
            _currentRatio = newRatio;
          });
          
          widget.onRatioChanged(newRatio);
        },
        onHorizontalDragEnd: (_) {
          setState(() {
            _isDragging = false;
          });
        },
        child: Container(
          width: 12,
          color: _isDragging 
              ? const Color(0xFF007AFF) 
              : const Color(0xFF3D3D3D),
          child: Center(
            child: Icon(
              Icons.drag_indicator,
              color: _isDragging ? Colors.white : Colors.white54,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
