// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:zhenic/core/enums/removed_state.dart';

class PersonSearchFilter {
  final int start;
  final int length;
  final RemovedState removedState;
  final String? name;
  final String? phoneNumber;
  final String? socialNumber;

  PersonSearchFilter({
    required this.start,
    required this.length,
    required this.removedState,
    this.name,
    this.phoneNumber,
    this.socialNumber,
  });

  

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'start': start,
      'length': length,
      'removedState': removedState.value,
      'name': name,
      'phoneNumber': phoneNumber,
      'socialNumber': socialNumber,
    };
  }

  factory PersonSearchFilter.fromMap(Map<String, dynamic> map) {
    return PersonSearchFilter(
      start: map['start'] as int,
      length: map['length'] as int,
      removedState: switch (map['removedState'] as int) {
        0 => RemovedState.activeData,
        1 => RemovedState.removedItems,
        2 => RemovedState.all,
        _ => throw Exception('Invalid removedState value: ${map['removedState']}'),
      },
      name: map['name'] != null ? map['name'] as String : null,
      phoneNumber: map['phoneNumber'] != null ? map['phoneNumber'] as String : null,
      socialNumber: map['socialNumber'] != null ? map['socialNumber'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PersonSearchFilter.fromJson(String source) => PersonSearchFilter.fromMap(json.decode(source) as Map<String, dynamic>);
}
