class Event {
  String name;
  DateTime date;
  int maxCapacity;

  Event({
    required this.name,
    required this.date,
    required this.maxCapacity,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'date': date.toIso8601String(),
      'maxCapacity': maxCapacity,
    };
  }

  factory Event.fromMap(Map<dynamic, dynamic> map) {
    return Event(
      name: map['name'],
      date: DateTime.parse(map['date']),
      maxCapacity: map['maxCapacity'],
    );
  }
}
