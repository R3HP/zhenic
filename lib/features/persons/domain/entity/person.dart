// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Person {
  final int id;
  final String firstName;
  final String lastName;
  final String socialNumber;
  final String phoneNumber;
  final int appointmentsCount;
  final bool isDeleted;
  final String? deleteReason;
  final DateTime? deleteTime;

  const Person({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.socialNumber,
    required this.phoneNumber,
    required this.appointmentsCount,
    required this.isDeleted,
    required this.deleteReason,
    required this.deleteTime,
  });

  Person copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? socialNumber,
    String? phoneNumber,
    int? appointmentsCount,
    bool? isDeleted,
    String? deleteReason,
    DateTime? deleteTime,
  }) {
    return Person(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      socialNumber: socialNumber ?? this.socialNumber,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      appointmentsCount: appointmentsCount ?? this.appointmentsCount,
      isDeleted: isDeleted ?? this.isDeleted,
      deleteReason: deleteReason ?? this.deleteReason,
      deleteTime: deleteTime ?? this.deleteTime,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'socialNumber': socialNumber,
      'phoneNumber': phoneNumber,
      'appointmentsCount': appointmentsCount,
      'isDeleted': isDeleted ? true : null,
      'deleteReason': deleteReason,
      'deleteTime': deleteTime?.millisecondsSinceEpoch,
    };
  }

  factory Person.fromMap(Map<String, dynamic> map) {
    return Person(
      id: map['id'] as int,
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      socialNumber: map['socialNumber'] as String,
      phoneNumber: map['phoneNumber'] as String,
      appointmentsCount: map['appointmentsCount'] as int,
      isDeleted: map['isDeleted'] != null ? map['isDeleted'] as bool : false,
      deleteReason: map['deleteReason'] != null ? map['deleteReason'] as String : null,
      deleteTime: map['deleteTime'] != null ? DateTime.fromMillisecondsSinceEpoch(map['deleteTime'] as int) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Person.fromJson(String source) => Person.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Person(id: $id, firstName: $firstName, lastName: $lastName, socialNumber: $socialNumber, phoneNumber: $phoneNumber, appointmentsCount: $appointmentsCount, isDeleted: $isDeleted, deleteReason: $deleteReason, deleteTime: $deleteTime)';
  }

  @override
  bool operator ==(covariant Person other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.firstName == firstName &&
      other.lastName == lastName &&
      other.socialNumber == socialNumber &&
      other.phoneNumber == phoneNumber &&
      other.appointmentsCount == appointmentsCount &&
      other.isDeleted == isDeleted &&
      other.deleteReason == deleteReason &&
      other.deleteTime == deleteTime;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      firstName.hashCode ^
      lastName.hashCode ^
      socialNumber.hashCode ^
      phoneNumber.hashCode ^
      appointmentsCount.hashCode ^
      isDeleted.hashCode ^
      deleteReason.hashCode ^
      deleteTime.hashCode;
  }
}
