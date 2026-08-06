import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

class TrendChart extends StatefulWidget {
  final List<String> labels;
  final List<double> incomeData;
  final List<double> expenseData;

  const TrendChart({
    super.key,
    required this.labels,
    required this.incomeData,
    required this.expenseData,
  });

  @override
  State<TrendChart> createState() => _TrendChartState();
}

class _TrendChartState extends State<TrendChart> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final maxValue = [...widget.incomeData, ...widget.expenseData]
      .reduce((a, b) => a > b ? a : b);
    final adjustedMax = maxValue == 0 ? 100.0 : maxValue * 1.2;

    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              l10n.trend7Days,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                _buildYAxis(adjustedMax),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildChartContent(adjustedMax),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _buildXAxis(),
          const SizedBox(height: 8),
          _buildLegend(l10n),
        ],
      ),
    );
  }

  Widget _buildYAxis(double maxValue) {
    final values = [maxValue, maxValue * 0.75, maxValue * 0.5, maxValue * 0.25, 0.0];
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: values.map((v) {
        return Text(
          v >= 1000 ? '${(v / 1000).toStringAsFixed(1)}k' : v.toStringAsFixed(0),
          style: const TextStyle(fontSize: 10, color: AppTheme.hintColor),
        );
      }).toList(),
    );
  }

  Widget _buildChartContent(double maxValue) {
    final incomePoints = widget.incomeData.asMap().entries.map((e) {
      return Offset(
        e.key.toDouble() / (widget.incomeData.length - 1),
        1 - (e.value / maxValue),
      );
    }).toList();

    final expensePoints = widget.expenseData.asMap().entries.map((e) {
      return Offset(
        e.key.toDouble() / (widget.expenseData.length - 1),
        1 - (e.value / maxValue),
      );
    }).toList();

    return GestureDetector(
      onTapDown: (details) {
        final box = context.findRenderObject() as RenderBox;
        final localX = details.localPosition.dx / box.size.width;
        final index = (localX * (widget.labels.length - 1)).round();
        final clamped = index.clamp(0, widget.labels.length - 1);
        setState(() {
          if (_selectedIndex == clamped) {
            _selectedIndex = null;
          } else {
            _selectedIndex = clamped;
          }
        });
      },
      onLongPressStart: (details) {
        final box = context.findRenderObject() as RenderBox;
        final localX = details.localPosition.dx / box.size.width;
        final index = (localX * (widget.labels.length - 1)).round();
        setState(() {
          _selectedIndex = index.clamp(0, widget.labels.length - 1);
        });
      },
      onLongPressEnd: (_) {
        setState(() {
          _selectedIndex = null;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Stack(
        children: [
          CustomPaint(
            painter: TrendLinePainter(
              incomePoints: incomePoints,
              expensePoints: expensePoints,
              incomeColor: AppTheme.incomeColor,
              expenseColor: AppTheme.expenseColor,
              selectedIndex: _selectedIndex,
            ),
            child: Container(),
          ),
          if (_selectedIndex != null) _buildTooltip(maxValue),
        ],
      ),
    );
  }

  Widget _buildTooltip(double maxValue) {
    final l10n = AppLocalizations.of(context);
    final index = _selectedIndex!;
    final income = widget.incomeData[index];
    final expense = widget.expenseData[index];
    final label = widget.labels[index];

    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.incomeColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${l10n.incomeLabel} ',
                  style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                ),
                Text(
                  '¥${income.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.incomeColor,
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.expenseColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${l10n.expenseLabel} ',
                  style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                ),
                Text(
                  '¥${expense.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.expenseColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildXAxis() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: widget.labels.map((label) {
        return Text(
          label.substring(3),
          style: const TextStyle(fontSize: 10, color: AppTheme.hintColor),
        );
      }).toList(),
    );
  }

  Widget _buildLegend(AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLegendItem(AppTheme.incomeColor, l10n.incomeLabel),
        const SizedBox(width: 24),
        _buildLegendItem(AppTheme.expenseColor, l10n.expenseLabel),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 3,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
        ),
      ],
    );
  }
}

class TrendLinePainter extends CustomPainter {
  final List<Offset> incomePoints;
  final List<Offset> expensePoints;
  final Color incomeColor;
  final Color expenseColor;
  final int? selectedIndex;

  TrendLinePainter({
    required this.incomePoints,
    required this.expensePoints,
    required this.incomeColor,
    required this.expenseColor,
    this.selectedIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final gridPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5
      ..color = AppTheme.hintColor.withOpacity(0.3);

    final dotPaint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 2.0;

    final gridCount = 4;
    for (int i = 0; i <= gridCount; i++) {
      final y = (size.height / gridCount) * i;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    if (incomePoints.length > 1) {
      paint.color = incomeColor;
      final path = Path();
      for (int i = 0; i < incomePoints.length; i++) {
        final offset = Offset(
          incomePoints[i].dx * size.width,
          incomePoints[i].dy * size.height,
        );
        if (i == 0) {
          path.moveTo(offset.dx, offset.dy);
        } else {
          path.lineTo(offset.dx, offset.dy);
        }
      }
      canvas.drawPath(path, paint);
    }

    if (expensePoints.length > 1) {
      paint.color = expenseColor;
      final path = Path();
      for (int i = 0; i < expensePoints.length; i++) {
        final offset = Offset(
          expensePoints[i].dx * size.width,
          expensePoints[i].dy * size.height,
        );
        if (i == 0) {
          path.moveTo(offset.dx, offset.dy);
        } else {
          path.lineTo(offset.dx, offset.dy);
        }
      }
      canvas.drawPath(path, paint);
    }

    for (final point in incomePoints) {
      final offset = Offset(point.dx * size.width, point.dy * size.height);
      dotPaint.color = incomeColor;
      canvas.drawCircle(offset, 3, dotPaint);
    }

    for (final point in expensePoints) {
      final offset = Offset(point.dx * size.width, point.dy * size.height);
      dotPaint.color = expenseColor;
      canvas.drawCircle(offset, 3, dotPaint);
    }

    if (selectedIndex != null) {
      final index = selectedIndex!;
      if (index < incomePoints.length) {
        final x = incomePoints[index].dx * size.width;
        canvas.drawLine(
          Offset(x, 0),
          Offset(x, size.height),
          Paint()
            ..color = Colors.grey.withOpacity(0.3)
            ..strokeWidth = 1.0
            ..style = PaintingStyle.stroke,
        );
      }
    }
  }

  @override
  bool shouldRepaint(TrendLinePainter oldDelegate) {
    return incomePoints != oldDelegate.incomePoints ||
        expensePoints != oldDelegate.expensePoints ||
        selectedIndex != oldDelegate.selectedIndex;
  }
}