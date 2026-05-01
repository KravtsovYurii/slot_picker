import 'package:equatable/equatable.dart';

class BreakPeriod extends Equatable {
  const BreakPeriod({
    required this.start,
    required this.end,
    required this.label,
  });

  final String start;
  final String end;
  final String label;

  @override
  List<Object?> get props => [start, end, label];
}
