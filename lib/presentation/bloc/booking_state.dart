import 'package:equatable/equatable.dart';
import '../../domain/entities/schedule_data.dart';
import '../../domain/entities/service.dart';
import '../../domain/entities/time_slot.dart';

abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingLoading extends BookingState {
  const BookingLoading();
}

class BookingError extends BookingState {
  final String message;

  const BookingError(this.message);

  @override
  List<Object?> get props => [message];
}

class BookingLoaded extends BookingState {
  final ScheduleData scheduleData;
  final Service? selectedService;
  final DateTime selectedDate;
  final List<TimeSlot> slots;
  final TimeSlot? selectedSlot;
  final String? confirmedBookingJson;

  const BookingLoaded({
    required this.scheduleData,
    required this.selectedDate,
    this.selectedService,
    this.slots = const [],
    this.selectedSlot,
    this.confirmedBookingJson,
  });

  BookingLoaded copyWith({
    Service? selectedService,
    bool clearService = false,
    DateTime? selectedDate,
    List<TimeSlot>? slots,
    TimeSlot? selectedSlot,
    bool clearSlot = false,
    String? confirmedBookingJson,
    bool clearConfirmed = false,
  }) {
    return BookingLoaded(
      scheduleData: scheduleData,
      selectedService: clearService
          ? null
          : selectedService ?? this.selectedService,
      selectedDate: selectedDate ?? this.selectedDate,
      slots: slots ?? this.slots,
      selectedSlot: clearSlot ? null : selectedSlot ?? this.selectedSlot,
      confirmedBookingJson: clearConfirmed
          ? null
          : confirmedBookingJson ?? this.confirmedBookingJson,
    );
  }

  @override
  List<Object?> get props => [
    scheduleData,
    selectedService,
    selectedDate,
    slots,
    selectedSlot,
    confirmedBookingJson,
  ];
}
