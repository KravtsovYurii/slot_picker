import '../../domain/entities/break_period.dart';

class BreakPeriodModel {
  const BreakPeriodModel({
    required this.start,
    required this.end,
    required this.label,
  });

  final String start;
  final String end;
  final String label;

  factory BreakPeriodModel.fromJson(Map<String, dynamic> json) =>
      BreakPeriodModel(
        start: json['start'] as String,
        end: json['end'] as String,
        label: json['label'] as String,
      );

  BreakPeriod toEntity() => BreakPeriod(start: start, end: end, label: label);
}
