import 'package:equatable/equatable.dart';

class Service extends Equatable {
  const Service({
    required this.id,
    required this.name,
    required this.durationMin,
  });

  final String id;
  final String name;
  final int durationMin;

  @override
  List<Object?> get props => [id, name, durationMin];
}
