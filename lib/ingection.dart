import 'package:get_it/get_it.dart';
import 'data/datasources/local_data_source.dart';
import 'data/repositories/schedule_repository_impl.dart';
import 'domain/repositories/schedule_repository.dart';
import 'domain/usecase/generate_slots.dart';
import 'domain/usecase/get_schedule_data.dart';
import 'presentation/bloc/booking_bloc.dart';

final sl = GetIt.instance;

void setupDependencies() {
  sl.registerLazySingleton<LocalDataSource>(() => LocalDataSourceImpl());

  sl.registerLazySingleton<ScheduleRepository>(
    () => ScheduleRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetScheduleData(sl()));
  sl.registerLazySingleton(() => GenerateSlots());
  sl.registerFactory(
    () => BookingBloc(getScheduleData: sl(), generateSlots: sl()),
  );
}
