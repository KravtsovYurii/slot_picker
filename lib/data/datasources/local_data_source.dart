import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/schedule_data_model.dart';
import '../../domain/entities/schedule_data.dart';

abstract class LocalDataSource {
  Future<ScheduleData> loadShedule();
}

class LocalDataSourceImpl implements LocalDataSource {
  @override
  Future<ScheduleData> loadShedule() async {
    final scheduleData = await rootBundle.loadString('assets/schedule.json');
    final json = jsonDecode(scheduleData) as Map<String, dynamic>;
    return ScheduleDataModel.fromJson(json).toEntity();
  }
}
