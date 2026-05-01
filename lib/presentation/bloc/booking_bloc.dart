import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/time_slot.dart';
import '../../domain/usecase/generate_slots.dart';
import '../../domain/usecase/get_schedule_data.dart';
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  BookingBloc({
    required GetScheduleData getScheduleData,
    required GenerateSlots generateSlots,
  }) : _getScheduleData = getScheduleData,
       _generateSlots = generateSlots,
       super(const BookingInitial()) {
    on<LoadSchedule>(_onLoadSchedule);
    on<ServiceSelected>(_onServiceSelected);
    on<DateSelected>(_onDateSelected);
    on<SlotTapped>(_onSlotTapped);
    on<ConfirmBooking>(_onConfirmBooking);
  }

  final GetScheduleData _getScheduleData;
  final GenerateSlots _generateSlots;

  Future<void> _onLoadSchedule(
    LoadSchedule event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      final data = await _getScheduleData();
      emit(BookingLoaded(scheduleData: data, selectedDate: _today()));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  void _onServiceSelected(ServiceSelected event, Emitter<BookingState> emit) {
    if (state is! BookingLoaded) return;
    final loaded = state as BookingLoaded;

    final slots = _generateSlots(
      date: loaded.selectedDate,
      service: event.service,
      scheduleData: loaded.scheduleData,
      now: DateTime.now(),
    );

    emit(
      loaded.copyWith(
        selectedService: event.service,
        slots: slots,
        clearSlot: true,
        clearConfirmed: true,
      ),
    );
  }

  void _onDateSelected(DateSelected event, Emitter<BookingState> emit) {
    if (state is! BookingLoaded) return;
    final loaded = state as BookingLoaded;

    final slots = loaded.selectedService != null
        ? _generateSlots(
            date: event.date,
            service: loaded.selectedService!,
            scheduleData: loaded.scheduleData,
            now: DateTime.now(),
          )
        : <TimeSlot>[];

    emit(
      loaded.copyWith(
        selectedDate: event.date,
        slots: slots,
        clearSlot: true,
        clearConfirmed: true,
      ),
    );
  }

  void _onSlotTapped(SlotTapped event, Emitter<BookingState> emit) {
    if (state is! BookingLoaded) return;
    final loaded = state as BookingLoaded;
    if (!event.slot.isAvailable) return;

    if (loaded.selectedSlot == event.slot) {
      emit(loaded.copyWith(clearSlot: true, clearConfirmed: true));
    } else {
      emit(loaded.copyWith(selectedSlot: event.slot, clearConfirmed: true));
    }
  }

  void _onConfirmBooking(ConfirmBooking event, Emitter<BookingState> emit) {
    if (state is! BookingLoaded) return;
    final loaded = state as BookingLoaded;
    if (loaded.selectedSlot == null || loaded.selectedService == null) return;

    final slot = loaded.selectedSlot!;
    final bookingJson = jsonEncode({
      'serviceId': loaded.selectedService!.id,
      'date': _formatDate(loaded.selectedDate),
      'startTime': _formatTime(slot.start),
      'endTime': _formatTime(slot.end),
    });

    // ignore: avoid_print
    print('[BookingBloc] Confirmed booking: $bookingJson');

    emit(loaded.copyWith(confirmedBookingJson: bookingJson));
  }

  DateTime _today() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  String _formatDate(DateTime d) {
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year}-$m-$day';
  }

  String _formatTime(DateTime d) {
    final h = d.hour.toString().padLeft(2, '0');
    final m = d.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
