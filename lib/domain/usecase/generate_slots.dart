import '../entities/service.dart';
import '../entities/time_slot.dart';
import '../entities/schedule_data.dart';

class GenerateSlots {
  static const _step = Duration(minutes: 15);

  List<TimeSlot> call({
    required DateTime date,
    required Service service,
    required ScheduleData scheduleData,
    required DateTime now,
  }) {
    final wh = scheduleData.workingHours;
    final bm = Duration(minutes: scheduleData.bufferMin);
    final duration = Duration(minutes: service.durationMin);

    final workStart = _parseTime(date, wh.start);
    final workEnd = _parseTime(date, wh.end);

    final breaks = wh.breaks
        .map(
          (b) => (
            start: _parseTime(date, b.start),
            end: _parseTime(date, b.end),
            label: b.label,
          ),
        )
        .toList();

    final dateStr = _formatDate(date);
    final dayAppts = scheduleData.appointments
        .where((a) => a.date == dateStr)
        .map(
          (a) => (
            start: _parseTime(date, a.start),
            end: _parseTime(date, a.end),
            clientName: a.clientName,
          ),
        )
        .toList();

    final slots = <TimeSlot>[];
    var current = workStart;

    while (true) {
      final slotEnd = current.add(duration);
      if (slotEnd.isAfter(workEnd)) break;

      slots.add(
        _classify(
          start: current,
          end: slotEnd,
          date: date,
          breaks: breaks,
          appointments: dayAppts,
          buffer: bm,
          now: now,
        ),
      );

      current = current.add(_step);
    }

    return slots;
  }

  TimeSlot _classify({
    required DateTime start,
    required DateTime end,
    required DateTime date,
    required List<({DateTime start, DateTime end, String label})> breaks,
    required List<({DateTime start, DateTime end, String clientName})>
    appointments,
    required Duration buffer,
    required DateTime now,
  }) {
    if (start.isBefore(now)) {
      return TimeSlot(
        start: start,
        end: end,
        status: SlotStatus.past,
        reason: 'Час вже минув',
      );
    }

    for (final br in breaks) {
      if (_overlaps(start, end, br.start, br.end)) {
        return TimeSlot(
          start: start,
          end: end,
          status: SlotStatus.breakTime,
          reason: br.label,
        );
      }
    }

    for (final appt in appointments) {
      final zoneStart = appt.start.subtract(buffer);
      final zoneEnd = appt.end.add(buffer);

      if (_overlaps(start, end, zoneStart, zoneEnd)) {
        if (_overlaps(start, end, appt.start, appt.end)) {
          return TimeSlot(
            start: start,
            end: end,
            status: SlotStatus.occupied,
            reason: appt.clientName,
          );
        } else {
          return TimeSlot(
            start: start,
            end: end,
            status: SlotStatus.occupied,
            reason: 'Буфер (${appt.clientName})',
          );
        }
      }
    }

    return TimeSlot(start: start, end: end, status: SlotStatus.available);
  }

  bool _overlaps(
    DateTime aStart,
    DateTime aEnd,
    DateTime bStart,
    DateTime bEnd,
  ) {
    return aStart.isBefore(bEnd) && aEnd.isAfter(bStart);
  }

  DateTime _parseTime(DateTime date, String hhmm) {
    final parts = hhmm.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  String _formatDate(DateTime date) {
    final y = date.year;
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
