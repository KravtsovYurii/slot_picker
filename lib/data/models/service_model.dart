import '../../domain/entities/service.dart';

class ServiceModel {
  const ServiceModel({
    required this.id,
    required this.name,
    required this.durationMin,
  });

  final String id;
  final String name;
  final int durationMin;

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
    id: json['id'] as String,
    name: json['name'] as String,
    durationMin: json['durationMinutes'] as int,
  );

  Service toEntity() => Service(id: id, name: name, durationMin: durationMin);
}
