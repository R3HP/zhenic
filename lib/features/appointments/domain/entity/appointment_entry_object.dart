class AppointmentEntryObject {

  final int personId;
  final DateTime startTime;
  final DateTime endTime;
  final String title;
  final String? description;

  

  AppointmentEntryObject({
    required this.personId,
    required this.startTime,
    required this.endTime,
    required this.title,
    this.description,
  });

  

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'personId': personId,
      'startTime': startTime.millisecondsSinceEpoch,
      'endTime': endTime.millisecondsSinceEpoch,
      'title': title,
      'description': description,
    };
  }

}
