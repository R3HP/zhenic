import 'package:zhenic/features/appointments/data/datasource/appoinment_datasource.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment_entry_object.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment_search_filter.dart';
import 'package:zhenic/features/appointments/domain/repository/appointment_repository.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  final AppointmentDatasource datasource;

  AppointmentRepositoryImpl({required this.datasource});

  @override
  Future<void> createAppointment({required AppointmentEntryObject appointmentEntry}) {
    return datasource.create(appointmentEntry: appointmentEntry);
  }

  @override
  Future<void> deleteAppointment({required int id, required String reason}) {
    return datasource.delete(id: id, reason: reason);
  }

  @override
  Future<Appointment> getAppointment({required int id}) {
    return datasource.get(id: id);
  }

  @override
  Future<List<Appointment>> getList({required AppointmentSearchFilter filter}) {
    return datasource.getList(filter: filter);
  }

  @override
  Future<void> restoreAppointment({required int id}) {
    return datasource.restore(id:id);
  }

  @override
  Future<void> updateAppointment({required int id, required AppointmentEntryObject appointmentEntry}) {
    return datasource.update(id: id, appointmentEntry: appointmentEntry);
  }
}