part of 'create_leave_bloc.dart';

@freezed
class CreateLeaveEvent with _$CreateLeaveEvent {
  const factory CreateLeaveEvent.started() = _Started;
  const factory CreateLeaveEvent.createLeave({
    required int leaveTypeId,
    required String startDate,
    required String endDate,
    int? totalDays, // Allow manual override
    required String reason,
    File? attachment,
  }) = _CreateLeave;
}
