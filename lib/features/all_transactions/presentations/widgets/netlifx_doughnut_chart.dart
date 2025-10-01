import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:kobi_pay/core/constants.dart';

class NetflixDonutChart extends StatefulWidget {
  final List<double> values;
  final List<Color> colors;
  final List<String> categories;
  final double total;
  const NetflixDonutChart({
    super.key,
    required this.values,
    required this.colors,
    required this.categories,
    required this.total,
  });

  @override
  State<NetflixDonutChart> createState() => _NetflixDonutChartState();
}

class _NetflixDonutChartState extends State<NetflixDonutChart> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 260,
              height: 260,
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    touchCallback: (event, pieTouchResponse) {
                      setState(() {
                        if (!event.isInterestedForInteractions ||
                            pieTouchResponse == null ||
                            pieTouchResponse.touchedSection == null) {
                          touchedIndex = -1;
                          return;
                        }
                        touchedIndex = pieTouchResponse
                            .touchedSection!
                            .touchedSectionIndex;
                      });
                    },
                  ),
                  borderData: FlBorderData(show: false),
                  sectionsSpace: 5,
                  centerSpaceRadius: 75,
                  sections: List.generate(widget.values.length, (i) {
                    final isTouched = i == touchedIndex;
                    final radius = isTouched ? 62.0 : 54.0;
                    return PieChartSectionData(
                      color: widget.colors[i % widget.colors.length],
                      value: widget.values[i],
                      radius: radius,
                      title: '',
                    );
                  }),
                ),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      widget.total.abs().toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 20),
                      child: Text(
                        '\$',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.red,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  'Netflix Expenses',
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
