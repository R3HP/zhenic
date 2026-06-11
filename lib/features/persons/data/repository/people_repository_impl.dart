import 'package:zhenic/features/persons/data/datasource/people_datasource.dart';
import 'package:zhenic/features/persons/domain/entity/person.dart';
import 'package:zhenic/features/persons/domain/entity/person_entry_object.dart';
import 'package:zhenic/features/persons/domain/entity/person_search_filter.dart';
import 'package:zhenic/features/persons/domain/repository/people_repository.dart';

class PersonRepositoryImpl
    implements PersonRepository {

  final PersonDatasource datasource;

  PersonRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<List<Person>> search({
    required String query,
    int page = 0,
  }) {
    return datasource.search(
      query: query,
      page: page,
    );
  }

  @override
  Future<List<Person>> getList({
    required PersonSearchFilter filter,
  }) {
    return datasource.getList(
      filter: filter,
    );
  }

  @override
  Future<Person> get({
    required int id,
  }) {
    return datasource.get(
      id: id,
    );
  }

  @override
  Future<void> create({
    required PersonEntryObject personEntry,
  }) {
    return datasource.create(
      personEntry: personEntry,
    );
  }

  @override
  Future<void> update({
    required int id,
    required PersonEntryObject personEntry,
  }) {
    return datasource.update(
      id: id,
      personEntry: personEntry,
    );
  }

  @override
  Future<void> delete({
    required int id,
    required String reason,
  }) {
    return datasource.delete(
      id: id,
      reason: reason,
    );
  }

  @override
  Future<void> restore({
    required int id,
  }) {
    return datasource.restore(
      id: id,
    );
  }
}