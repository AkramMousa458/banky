part of 'appointment_selection_cubit.dart';

sealed class AppointmentSelectionState extends Equatable {
  const AppointmentSelectionState();

  @override
  List<Object?> get props => [];
}

class AppointmentSelectionInitial extends AppointmentSelectionState {
  const AppointmentSelectionInitial();
}

class AppointmentSelectionLoading extends AppointmentSelectionState {
  const AppointmentSelectionLoading();
}

class AppointmentSelectionSuccess extends AppointmentSelectionState {
  final List<AppointmentDateModel> dates;
  final AppointmentDateModel selectedDate;
  final List<TimeSlotModel> morningSlots;
  final List<TimeSlotModel> afternoonSlots;
  final TimeSlotModel? selectedSlot;
  final bool isLoadingSlots;
  final String? failureMessage;

  const AppointmentSelectionSuccess({
    required this.dates,
    required this.selectedDate,
    required this.morningSlots,
    required this.afternoonSlots,
    required this.selectedSlot,
    this.isLoadingSlots = false,
    this.failureMessage,
  });

  AppointmentSelectionSuccess copyWith({
    List<AppointmentDateModel>? dates,
    AppointmentDateModel? selectedDate,
    List<TimeSlotModel>? morningSlots,
    List<TimeSlotModel>? afternoonSlots,
    TimeSlotModel? selectedSlot,
    bool? isLoadingSlots,
    String? failureMessage,
    bool clearSelectedSlot = false,
    bool clearFailureMessage = false,
  }) {
    return AppointmentSelectionSuccess(
      dates: dates ?? this.dates,
      selectedDate: selectedDate ?? this.selectedDate,
      morningSlots: morningSlots ?? this.morningSlots,
      afternoonSlots: afternoonSlots ?? this.afternoonSlots,
      selectedSlot: clearSelectedSlot
          ? null
          : (selectedSlot ?? this.selectedSlot),
      isLoadingSlots: isLoadingSlots ?? this.isLoadingSlots,
      failureMessage: clearFailureMessage
          ? null
          : (failureMessage ?? this.failureMessage),
    );
  }

  @override
  List<Object?> get props => [
    dates,
    selectedDate,
    morningSlots,
    afternoonSlots,
    selectedSlot,
    isLoadingSlots,
    failureMessage,
  ];
}

class AppointmentSelectionFailure extends AppointmentSelectionState {
  final String message;

  const AppointmentSelectionFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
