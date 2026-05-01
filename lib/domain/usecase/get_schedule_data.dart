import '../entities/schedule_data.dart';
import '../repositories/schedule_repository.dart';

class GetScheduleData {
  GetScheduleData(this.repository);

  final ScheduleRepository repository;

  Future<ScheduleData> call() => repository.getScheduleData();
}
