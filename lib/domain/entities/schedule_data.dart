import 'service.dart';
import 'appointment.dart';
import 'working_hours.dart';
import 'package:equatable/equatable.dart';

class ScheduleData extends Equatable {
  const ScheduleData({
    required this.bufferMin,
    required this.workingHours,
    required this.services,
    required this.appointments,
  });

  final int bufferMin;
  final WorkingHours workingHours;
  final List<Service> services;
  final List<Appointment> appointments;

  @override
  List<Object?> get props => [bufferMin];
}
