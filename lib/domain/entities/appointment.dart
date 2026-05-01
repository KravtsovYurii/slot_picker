import 'package:equatable/equatable.dart';

class Appointment extends Equatable {
  const Appointment({
    required this.id,
    required this.date,
    required this.start,
    required this.end,
    required this.clientName,
  });

  final String id;
  final String date;
  final String start;
  final String end;
  final String clientName;

  @override
  List<Object?> get props => [id, date, start, end, clientName];
}
