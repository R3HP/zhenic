// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:zhenic/core/enums/removed_state.dart';

class AppointmentSearchFilter {
  final int start;
  final int length;
  final RemovedState removedState;
  final int from;
  final int to;
  final String title;
  final int personId;

  AppointmentSearchFilter({
    required this.start,
    required this.length,
    required this.removedState,
    required this.from,
    required this.to,
    required this.title,
    required this.personId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'start': start,
      'length': length,
      'removedState': removedState.value,
      'from': from,
      'to': to,
      'title': title,
      'personId': personId,
    };
  }

  factory AppointmentSearchFilter.fromMap(Map<String, dynamic> map) {
    return AppointmentSearchFilter(
      start: map['start'] as int,
      length: map['length'] as int,
      removedState: switch (map['removedState'] as int) {
        0 => RemovedState.activeData,
        1 => RemovedState.removedItems,
        2 => RemovedState.all,
        _ => throw Exception('Invalid removedState value: ${map['removedState']}'),
      },
      from: map['from'] as int,
      to: map['to'] as int,
      title: map['title'] as String,
      personId: map['personId'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory AppointmentSearchFilter.fromJson(String source) => AppointmentSearchFilter.fromMap(json.decode(source) as Map<String, dynamic>);
}
