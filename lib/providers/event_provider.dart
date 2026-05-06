import 'package:flutter/material.dart';
import '../models/event.dart';
import '../models/participant.dart';

class EventProvider extends ChangeNotifier {
  Event? _currentEvent;
  final List<Participant> _participants = [];

  Event? get currentEvent => _currentEvent;
  List<Participant> get participants => _participants;

  int get checkedInCount => _participants.length;

  int get remainingCapacity {
    if (_currentEvent == null) return 0;
    return _currentEvent!.maxCapacity - checkedInCount;
  }

  void createEvent(String name, DateTime date, int maxCapacity) {
    _currentEvent = Event(name: name, date: date, maxCapacity: maxCapacity);
    // On new event, clear previous participants for now
    _participants.clear();
    notifyListeners();
  }

  // Returns null if successful, or an error message if failed
  String? checkInParticipant(String id) {
    if (_currentEvent == null) return 'No event setup.';
    if (remainingCapacity <= 0) return 'Event is at full capacity.';
    
    bool isDuplicate = _participants.any((p) => p.id == id);
    if (isDuplicate) return 'Participant already checked in.';

    _participants.insert(0, Participant(id: id, checkInTime: DateTime.now()));
    notifyListeners();
    return null;
  }
}
