import 'package:equatable/equatable.dart';

enum SlotStatus { available, occupied, past, breakTime, outOfHours }

class TimeSlot extends Equatable {
  const TimeSlot({
    required this.start,
    required this.end,
    required this.status,
    this.reason,
  });

  final DateTime start;
  final DateTime end;
  final SlotStatus status;
  final String? reason;

  bool get isAvailable => status == SlotStatus.available;

  @override
  List<Object?> get props => [start, end, status, reason];
}
