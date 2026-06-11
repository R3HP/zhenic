import 'package:zhenic/features/appointments/domain/entity/appointment.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment_entry_object.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment_search_filter.dart';

abstract class AppointmentRepository {
  Future<List<Appointment>> getList({
    required AppointmentSearchFilter filter,
  });

  Future<Appointment> getAppointment({
    required int id,
  });

  Future<void> createAppointment({
    required AppointmentEntryObject appointmentEntry,
  });

  Future<void> updateAppointment({
    required int id,
    required AppointmentEntryObject appointmentEntry,
  });

  Future<void> deleteAppointment({
    required int id,
    required String reason,
  });

  Future<void> restoreAppointment({
    required int id,
  });
}