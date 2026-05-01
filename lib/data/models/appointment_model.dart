import '../../domain/entities/appointment.dart';

class AppointmentModel {
  const AppointmentModel({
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

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      AppointmentModel(
        id: json['id'] as String,
        date: json['date'] as String,
        start: json['start'] as String,
        end: json['end'] as String,
        clientName: json['clientName'] as String,
      );

  Appointment toEntity() => Appointment(
    id: id,
    date: date,
    start: start,
    end: end,
    clientName: clientName,
  );
}
