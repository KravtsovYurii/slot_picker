import 'package:equatable/equatable.dart';
import 'package:slot_picker/domain/entities/break_period.dart';

class WorkingHours extends Equatable {
  const WorkingHours({
    required this.start,
    required this.end,
    required this.breaks,
  });

  final String start;
  final String end;
  final List<BreakPeriod> breaks;

  @override
  List<Object?> get props => [start, end, breaks];
}
