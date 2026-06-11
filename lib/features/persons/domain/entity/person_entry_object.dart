class PersonEntryObject {
  final String firstName;
  final String lastName;
  final String socialNumber;
  final String phoneNumber;

  PersonEntryObject({required this.firstName, required this.lastName, required this.socialNumber, required this.phoneNumber});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firstName': firstName,
      'lastName': lastName,
      'socialNumber': socialNumber,
      'phoneNumber': phoneNumber,
    };
  }
}
