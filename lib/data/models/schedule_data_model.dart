import '../../domain/entities/schedule_data.dart';
import 'appointment_model.dart';
import 'service_model.dart';
import 'working_hours_model.dart';

class ScheduleDataModel {
  const ScheduleDataModel({
    required this.bufferMin,
    required this.workingHours,
    required this.services,
    required this.appointments,
  });

  final int bufferMin;
  final WorkingHoursModel workingHours;
  final List<ServiceModel> services;
  final List<AppointmentModel> appointments;

  factory ScheduleDataModel.fromJson(Map<String, dynamic> json) =>
      ScheduleDataModel(
        workingHours: WorkingHoursModel.fromJson(
          json['workingHours'] as Map<String, dynamic>,
        ),
        bufferMin: json['bufferMinutes'] as int,
        services: (json['services'] as List<dynamic>)
            .map((s) => ServiceModel.fromJson(s as Map<String, dynamic>))
            .toList(),
        appointments: (json['appointments'] as List<dynamic>)
            .map((a) => AppointmentModel.fromJson(a as Map<String, dynamic>))
            .toList(),
      );

  ScheduleData toEntity() => ScheduleData(
    workingHours: workingHours.toEntity(),
    bufferMin: bufferMin,
    services: services.map((s) => s.toEntity()).toList(),
    appointments: appointments.map((a) => a.toEntity()).toList(),
  );
}
