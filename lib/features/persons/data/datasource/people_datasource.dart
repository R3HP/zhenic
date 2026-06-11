// import 'package:dio/dio.dart';
// import 'package:zhenic/core/constants/app_url.dart';
// import 'package:zhenic/features/persons/domain/entity/person.dart';
// import 'package:zhenic/features/persons/domain/entity/person_entry_object.dart';
// import 'package:zhenic/features/persons/domain/entity/person_search_filter.dart';

// abstract class PersonDatasource {
//   Future<List<Person>> search({required String query, int page = 0});
//   Future<List<Person>> getList({required PersonSearchFilter filter});
//   Future<Person> get({required int id});
//   Future<void> create({required PersonEntryObject personEntry});
//   Future<void> delete({required int id, required String reason});
//   Future<void> update({required int id, required PersonEntryObject personEntry});
//   Future<void> restore({required int id});
// }

// class WebPersonDatasource implements PersonDatasource {
//   final Dio dio;

//   WebPersonDatasource({required this.dio});

//   static const String sectionUrl = '/People/';

//   @override
//   Future<List<Person>> search({required String query, int page = 0}) async {
//     try {
//       final response = await dio.post(
//         '$baseUrl${sectionUrl}GetSelectList?query=$query&Page=$page',
//       );
//       if (response.statusCode != 200) {
//         throw Exception('Failed');
//       }
//       if (response.data['data'] == null) {
//         throw Exception('user not found');
//       }
//       return (response.data['data'] as List).map((e) => Person.fromMap(e))
//           .toList();
//     } catch (e) {
//       rethrow;
//     }
//   }

//   @override
//   Future<void> create({required PersonEntryObject personEntry}) async {
//     try {
//       final response = await dio.post(
//         '$baseUrl${sectionUrl}Save',
//         data: {
//           "firstName": personEntry.firstName,
//           "lastName": personEntry.lastName,
//           "socialNumber": personEntry.socialNumber,
//           "phoneNumber": personEntry.phoneNumber,
//         },
//       );
//       // Validation Errors Need To Be handled;

//       if (response.statusCode != 200 || response.data['success'] != true) {
//         throw Exception('Failed');
//       }
//       if (response.data['data'] == null) {
//         throw Exception('user not found');
//       }
//       return;
//     } catch (e) {
//       rethrow;
//     }
//   }

//   @override
//   Future<void> delete({required int id, required String reason}) async {
//     try {
//       final response = await dio.post(
//         '$baseUrl${sectionUrl}Delete',
//         data: {"id": id, "deleteReason": reason},
//       );
//       if (response.statusCode != 200 || response.data['success'] != true) {
//         throw Exception('Failed');
//       }
//       if (response.data['data'] == null) {
//         throw Exception('user not found');
//       }
//       return;
//     } catch (e) {
//       rethrow;
//     }
//   }

//   @override
//   Future<Person> get({required int id}) async {
//     try {
//       final response = await dio.post('$baseUrl${sectionUrl}Get?Id=$id');
//       if (response.statusCode != 200) {
//         throw Exception('Failed');
//       }
//       if (response.data['data'] == null) {
//         throw Exception('user not found');
//       }
//       return Person.fromMap(response.data['data']);
//     } catch (e) {
//       throw Exception('Failed');
//     }
//   }

//   @override
//   Future<List<Person>> getList({required PersonSearchFilter filter}) async {
//     try {
//       final response = await dio.post(
//         '$baseUrl${sectionUrl}GetList',
//         data: filter.toMap(),
//       );
//       if (response.statusCode != 200) {
//         throw Exception('Failed');
//       }
//       if (response.data['data'] == null) {
//         throw Exception('user not found');
//       }
//       return (response.data['data'] as List)
//           .map((e) => Person.fromMap(e))
//           .toList();
//     } catch (e) {
//       rethrow;
//     }
//   }

//   @override
//   Future<void> restore({required int id}) async {
//     try {
//       final response = await dio.post('$baseUrl${sectionUrl}Restore?Id=$id');
//       if (response.statusCode != 200) {
//         throw Exception('Failed');
//       }
//       if (response.data['data'] == null) {
//         throw Exception('user not found');
//       }
//       return;
//     } catch (e) {
//       rethrow;
//     }
//   }

//   @override
//   Future<void> update({required int id, required PersonEntryObject personEntry}) async {
//     try {
//       final response = await dio.post(
//         '$baseUrl${sectionUrl}Save',
//         data: {
//           "id": id,
//           "firstName": personEntry.firstName,
//           "lastName": personEntry.lastName,
//           "socialNumber": personEntry.socialNumber,
//           "phoneNumber": personEntry.phoneNumber,
//         },
//       );
//       // Validation Errors Need To Be handled;

//       if (response.statusCode != 200 || response.data['success'] != true) {
//         throw Exception('Failed');
//       }
//       if (response.data['data'] == null) {
//         throw Exception('user not found');
//       }
//       return;
//     } catch (e) {
//       rethrow;
//     }
//   }
// }

// -------------------------------------------------
import 'package:dio/dio.dart';
import 'package:zhenic/core/constants/app_url.dart';
import 'package:zhenic/core/exceptions/app_exception.dart';
import 'package:zhenic/core/exceptions/mapper.dart';
import 'package:zhenic/features/persons/domain/entity/person.dart';
import 'package:zhenic/features/persons/domain/entity/person_entry_object.dart';
import 'package:zhenic/features/persons/domain/entity/person_search_filter.dart';

abstract class PersonDatasource {
  Future<List<Person>> search({
    required String query,
    int page = 0,
  });

  Future<List<Person>> getList({
    required PersonSearchFilter filter,
  });

  Future<Person> get({
    required int id,
  });

  Future<void> create({
    required PersonEntryObject personEntry,
  });

  Future<void> update({
    required int id,
    required PersonEntryObject personEntry,
  });

  Future<void> delete({
    required int id,
    required String reason,
  });

  Future<void> restore({
    required int id,
  });
}

class WebPersonDatasource implements PersonDatasource {
  final Dio dio;

  WebPersonDatasource({
    required this.dio,
  });

  static const String sectionUrl = '/People/';

  void _validateResponse(Response response) {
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
  /// Implement based on actual validation response from server.
  void _validateSaveResponse(Response response) {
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

    /*
    Example:

    if (data['errors'] != null) {
      throw ValidationException(
        fieldErrors: ...
      );
    }
    */

    throw ServerException(
      data['message']?.toString() ??
          'عملیات با خطا مواجه شد',
    );
  }

  @override
  Future<List<Person>> search({
    required String query,
    int page = 0,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}GetSelectList',
        queryParameters: {
          'query': query,
          'page': page,
        },
      );

      _validateResponse(response);

      final data = response.data['data'];

      if (data == null) {
        return [];
      }

      return (data as List)
          .map((e) => Person.fromMap(e))
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<List<Person>> getList({
    required PersonSearchFilter filter,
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
          .map((e) => Person.fromMap(e))
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<Person> get({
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

      return Person.fromMap(data);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> create({
    required PersonEntryObject personEntry,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}Save',
        data: personEntry.toMap(),
      );

      _validateSaveResponse(response);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> update({
    required int id,
    required PersonEntryObject personEntry,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl${sectionUrl}Save',
        data: personEntry.toMap() .. ['id'] = id,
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