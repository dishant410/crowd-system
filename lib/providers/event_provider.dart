import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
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

  EventProvider() {
    _loadFromHive();
  }

  void _loadFromHive() {
    var eventBox = Hive.box('eventBox');
    var participantsBox = Hive.box('participantsBox');

    var savedEvent = eventBox.get('current_event');
    if (savedEvent != null) {
      _currentEvent = Event.fromMap(Map<String, dynamic>.from(savedEvent));
    }

    var savedParticipants = participantsBox.get('all_participants');
    if (savedParticipants != null) {
      List<dynamic> list = savedParticipants;
      _participants.addAll(list.map((e) => Participant.fromMap(Map<String, dynamic>.from(e))));
    }
    notifyListeners();
  }

  void _saveToHive() {
    var eventBox = Hive.box('eventBox');
    var participantsBox = Hive.box('participantsBox');

    if (_currentEvent != null) {
      eventBox.put('current_event', _currentEvent!.toMap());
    }
    
    participantsBox.put('all_participants', _participants.map((p) => p.toMap()).toList());
  }

  void createEvent(String name, DateTime date, int maxCapacity) {
    _currentEvent = Event(name: name, date: date, maxCapacity: maxCapacity);
    _participants.clear();
    _saveToHive();
    notifyListeners();
  }

  String? checkInParticipant(String id) {
    if (_currentEvent == null) return 'No event setup.';
    if (remainingCapacity <= 0) return 'Event is at full capacity.';
    
    bool isDuplicate = _participants.any((p) => p.id == id);
    if (isDuplicate) return 'Participant already checked in.';

    _participants.insert(0, Participant(id: id, checkInTime: DateTime.now()));
    _saveToHive();
    notifyListeners();
    return null;
  }
}
