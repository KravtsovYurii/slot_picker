import '../../domain/entities/schedule_data.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../datasources/local_data_source.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  ScheduleRepositoryImpl(this.dataSource);

  final LocalDataSource dataSource;

  @override
  Future<ScheduleData> getScheduleData() => dataSource.loadShedule();
}
