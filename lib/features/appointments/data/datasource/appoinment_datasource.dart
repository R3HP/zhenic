import 'package:dio/dio.dart';
import 'package:zhenic/core/constants/app_url.dart';
import 'package:zhenic/core/exceptions/app_exception.dart';
import 'package:zhenic/core/exceptions/mapper.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment_entry_object.dart';
import 'package:zhenic/features/appointments/domain/entity/appointment_search_filter.dart';

abstract class AppointmentDatasource {
  Future<List<Appointment>> getList({
    required AppointmentSearchFilter filter,
  });

  Future<Appointment> get({
    required int id,
  });

  Future<void> create({
    required AppointmentEntryObject appointmentEntry,
  });

  Future<void> update({
    required int id,
    required AppointmentEntryObject appointmentEntry,
  });

  Future<void> delete({
    required int id,
    required String reason,
  });

  Future<void> restore({
    required int id,
  });
}

class WebAppointmentDatasource
    implements AppointmentDatasource {
  final Dio dio;

  WebAppointmentDatasource({
    required this.dio,
  });

  static const String sectionUrl =
      '/Appointments/';

  void _validateResponse(
    Response response,
  ) {
    final data = response.data;

    if (data == null) {
      throw const ServerException();
    }

    if (data is! Map<String, dynamic>) {
      throw const ServerException();
    }

    if (data['success'] != true) {
      throw ServerException(
        data['message']?.toString() ??
            'عملیات با خطا مواجه شد',
      );
    }
  }

  /// TODO:
  /// Implement validation mapping when
  /// actual validation response becomes available.
  void _validateSaveResponse(
    Response response,
  ) {
    final data = response.data;

    if (data == null) {
      throw const ServerException();
    }

    if (data is! Map<String, dynamic>) {
      throw const ServerException();
    }

    if (data['success'] == true) {
      return;
    }

    throw ServerException(
      data['message']?.toString() ??
          'عملیات با خطا مواجه شد',
    );
  }

  @override
  Future<List<Appointment>> getList({
    required AppointmentSearchFilter filter,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}GetList',
        data: filter.toMap(),
      );

      _validateResponse(response);

      final data = response.data['data'];

      if (data == null) {
        return [];
      }

      return (data as List)
          .map(
            (e) => Appointment.fromMap(e),
          )
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<Appointment> get({
    required int id,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}Get',
        queryParameters: {
          'Id': id,
        },
      );

      _validateResponse(response);

      final data = response.data['data'];

      if (data == null) {
        throw const NotFoundException();
      }

      return Appointment.fromMap(data);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> create({
    required AppointmentEntryObject appointmentEntry,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}Save',
        data: appointmentEntry.toMap(),
      );

      _validateSaveResponse(response);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> update({
    required int id,
    required AppointmentEntryObject appointmentEntry,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}Save',
        data: appointmentEntry.toMap()..['id'] = id,
      );

      _validateSaveResponse(response);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> delete({
    required int id,
    required String reason,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}Delete',
        data: {
          'id': id,
          'deleteReason': reason,
        },
      );

      _validateResponse(response);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> restore({
    required int id,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}Restore',
        queryParameters: {
          'Id': id,
        },
      );

      _validateResponse(response);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}