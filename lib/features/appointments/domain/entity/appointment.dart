// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Appointment {
  final int id;
  final int personId;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final String title;
  final String? description;
  final bool isDeleted;
  final String? deleteReason;
  final DateTime? deleteTime;

  Appointment({
    required this.id,
    required this.personId,
    required this.startDateTime,
    required this.endDateTime,
    required this.title,
    this.description,
    required this.isDeleted,
    this.deleteReason,
    this.deleteTime,
  });

  Appointment copyWith({
    int? id,
    int? personId,
    DateTime? startDateTime,
    DateTime? endDateTime,
    String? title,
    String? description,
    bool? isDeleted,
    String? deleteReason,
    DateTime? deleteTime,
  }) {
    return Appointment(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
      title: title ?? this.title,
      description: description ?? this.description,
      isDeleted: isDeleted ?? this.isDeleted,
      deleteReason: deleteReason ?? this.deleteReason,
      deleteTime: deleteTime ?? this.deleteTime,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'personId': personId,
      'startDateTime': startDateTime.millisecondsSinceEpoch,
      'endDateTime': endDateTime.millisecondsSinceEpoch,
      'title': title,
      'description': description,
      'isDeleted': isDeleted ? true : null,
      'deleteReason': deleteReason,
      'deleteTime': deleteTime?.millisecondsSinceEpoch,
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    // TODO: Verify if API timestamps are seconds or milliseconds.
    
    final start = map['startDateTime'] as int;
    final end = map['endDateTime'] as int;
    return Appointment(
      id: map['id'] as int,
      personId: map['personId'] as int,
      startDateTime: DateTime.fromMillisecondsSinceEpoch(
        start,
      ),
      endDateTime: DateTime.fromMillisecondsSinceEpoch(
        end,
      ),
      title: map['title'] as String,
      description: map['description'] != null
          ? map['description'] as String
          : null,
      isDeleted: map['isDeleted'] != null ? map['isDeleted'] as bool : false,
      deleteReason: map['deleteReason'] != null
          ? map['deleteReason'] as String
          : null,
      deleteTime: map['deleteTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['deleteTime'] as int)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Appointment.fromJson(String source) =>
      Appointment.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Appointment(id: $id, personId: $personId, startDateTime: $startDateTime, endDateTime: $endDateTime, title: $title, description: $description, isDeleted: $isDeleted, deleteReason: $deleteReason, deleteTime: $deleteTime)';
  }

  @override
  bool operator ==(covariant Appointment other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.personId == personId &&
        other.startDateTime == startDateTime &&
        other.endDateTime == endDateTime &&
        other.title == title &&
        other.description == description &&
        other.isDeleted == isDeleted &&
        other.deleteReason == deleteReason &&
        other.deleteTime == deleteTime;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        personId.hashCode ^
        startDateTime.hashCode ^
        endDateTime.hashCode ^
        title.hashCode ^
        description.hashCode ^
        isDeleted.hashCode ^
        deleteReason.hashCode ^
        deleteTime.hashCode;
  }
}
