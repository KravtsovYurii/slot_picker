import '../../domain/entities/working_hours.dart';
import 'break_period_model.dart';

class WorkingHoursModel {
  const WorkingHoursModel({
    required this.start,
    required this.end,
    required this.breaks,
  });

  final String start;
  final String end;
  final List<BreakPeriodModel> breaks;

  factory WorkingHoursModel.fromJson(Map<String, dynamic> json) =>
      WorkingHoursModel(
        start: json['start'] as String,
        end: json['end'] as String,
        breaks: (json['breaks'] as List<dynamic>)
            .map((b) => BreakPeriodModel.fromJson(b as Map<String, dynamic>))
            .toList(),
      );

  WorkingHours toEntity() => WorkingHours(
    start: start,
    end: end,
    breaks: breaks.map((b) => b.toEntity()).toList(),
  );
}
