import 'package:flutter_test/flutter_test.dart';
import 'package:slot_picker/domain/entities/appointment.dart';
import 'package:slot_picker/domain/entities/break_period.dart';
import 'package:slot_picker/domain/entities/schedule_data.dart';
import 'package:slot_picker/domain/entities/service.dart';
import 'package:slot_picker/domain/entities/time_slot.dart';
import 'package:slot_picker/domain/entities/working_hours.dart';
import 'package:slot_picker/domain/usecase/generate_slots.dart';

ScheduleData buildSchedule({
  String workStart = '10:00',
  String workEnd = '20:00',
  List<BreakPeriod> breaks = const [],
  int bufferMinutes = 15,
  List<Appointment> appointments = const [],
}) {
  return ScheduleData(
    workingHours: WorkingHours(start: workStart, end: workEnd, breaks: breaks),
    bufferMin: bufferMinutes,
    services: const [],
    appointments: appointments,
  );
}

int countAvailable(List<TimeSlot> slots) =>
    slots.where((s) => s.isAvailable).length;

void main() {
  final generateSlots = GenerateSlots();

  final testDate = DateTime(2026, 6, 15);
  final nowBeforeWork = DateTime(2026, 6, 15, 8, 0);

  test(
    'Послуга 150 хв, єдине вікно між записами 90 хв → 0 доступних слотів',
    () {
      final schedule = buildSchedule(
        workEnd: '14:00',
        appointments: [
          const Appointment(
            id: 'a1',
            date: '2026-06-15',
            start: '10:00',
            end: '11:00',
            clientName: 'Олена',
          ),
          const Appointment(
            id: 'a2',
            date: '2026-06-15',
            start: '13:00',
            end: '14:00',
            clientName: 'Ірина',
          ),
        ],
      );
      final service = const Service(
        id: 's1',
        name: 'Комплекс',
        durationMin: 150,
      );

      final slots = generateSlots(
        date: testDate,
        service: service,
        scheduleData: schedule,
        now: nowBeforeWork,
      );

      expect(
        countAvailable(slots),
        0,
        reason: 'Єдине вікно 90 хв менше за тривалість послуги 150 хв',
      );
    },
  );

  test('Послуга 90 хв, до кінця робочого дня 60 хв → слот 19:00 відсутній', () {
    final schedule = buildSchedule(workEnd: '20:00');
    final service = const Service(id: 's2', name: 'Педикюр', durationMin: 90);

    final slots = generateSlots(
      date: testDate,
      service: service,
      scheduleData: schedule,
      now: nowBeforeWork,
    );

    expect(
      slots.last.end.isAfter(DateTime(2026, 6, 15, 20, 0)),
      isFalse,
      reason: 'Жоден слот не виходить за межі робочого дня',
    );

    final hasSlot1900 = slots.any(
      (s) => s.start.hour == 19 && s.start.minute == 0,
    );
    expect(
      hasSlot1900,
      isFalse,
      reason: 'Слот 19:00 не генерується для послуги 90 хв',
    );
  });

  test(
    'Слот 13:45 перетинає перерву (обід 14:00–15:00) → статус breakTime',
    () {
      final schedule = buildSchedule(
        breaks: [
          const BreakPeriod(start: '14:00', end: '15:00', label: 'Обід'),
        ],
      );
      final service = const Service(id: 's3', name: 'Брови', durationMin: 30);

      final slots = generateSlots(
        date: testDate,
        service: service,
        scheduleData: schedule,
        now: nowBeforeWork,
      );

      final slot1345 = slots.firstWhere(
        (s) => s.start.hour == 13 && s.start.minute == 45,
        orElse: () => throw StateError('Слот 13:45 не знайдено'),
      );

      expect(
        slot1345.status,
        SlotStatus.breakTime,
        reason: 'Слот 13:45–14:15 перетинає обід → breakTime',
      );
      expect(slot1345.reason, 'Обід');

      final slot1330 = slots.firstWhere(
        (s) => s.start.hour == 13 && s.start.minute == 30,
        orElse: () => throw StateError('Слот 13:30 не знайдено'),
      );
      expect(
        slot1330.status,
        isNot(SlotStatus.breakTime),
        reason: 'Слот 13:30–14:00 не перетинає обід (end == breakStart)',
      );
    },
  );

  test(
    'Два записи поспіль з буфером 15 хв → між ними немає available слотів',
    () {
      final schedule = buildSchedule(
        appointments: [
          const Appointment(
            id: 'a1',
            date: '2026-06-15',
            start: '10:00',
            end: '11:00',
            clientName: 'Клієнт 1',
          ),
          const Appointment(
            id: 'a2',
            date: '2026-06-15',
            start: '11:15',
            end: '12:15',
            clientName: 'Клієнт 2',
          ),
        ],
      );
      final service = const Service(id: 's3', name: 'Брови', durationMin: 30);

      final slots = generateSlots(
        date: testDate,
        service: service,
        scheduleData: schedule,
        now: nowBeforeWork,
      );

      final between = slots.where(
        (s) =>
            !s.start.isBefore(DateTime(2026, 6, 15, 10, 0)) &&
            s.start.isBefore(DateTime(2026, 6, 15, 12, 30)),
      );

      expect(
        between.any((s) => s.isAvailable),
        isFalse,
        reason: 'Між двома записами з мінімальним буфером нема вільного місця',
      );
    },
  );
}
