import 'package:equatable/equatable.dart';
import '../../domain/entities/service.dart';
import '../../domain/entities/time_slot.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => [];
}

class LoadSchedule extends BookingEvent {
  const LoadSchedule();
}

class ServiceSelected extends BookingEvent {
  final Service service;

  const ServiceSelected(this.service);

  @override
  List<Object?> get props => [service];
}

class DateSelected extends BookingEvent {
  final DateTime date;

  const DateSelected(this.date);

  @override
  List<Object?> get props => [date];
}

class SlotTapped extends BookingEvent {
  final TimeSlot slot;

  const SlotTapped(this.slot);

  @override
  List<Object?> get props => [slot];
}

class ConfirmBooking extends BookingEvent {
  const ConfirmBooking();
}
