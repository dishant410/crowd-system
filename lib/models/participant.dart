class Participant {
  String id;
  DateTime checkInTime;

  Participant({
    required this.id,
    required this.checkInTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'checkInTime': checkInTime.toIso8601String(),
    };
  }

  factory Participant.fromMap(Map<dynamic, dynamic> map) {
    return Participant(
      id: map['id'],
      checkInTime: DateTime.parse(map['checkInTime']),
    );
  }
}
