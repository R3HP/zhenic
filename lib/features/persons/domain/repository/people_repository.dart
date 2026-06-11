import 'package:zhenic/features/persons/domain/entity/person.dart';
import 'package:zhenic/features/persons/domain/entity/person_entry_object.dart';
import 'package:zhenic/features/persons/domain/entity/person_search_filter.dart';

abstract interface class PersonRepository {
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