import 'package:flutter/foundation.dart';

import '../data/entry.dart';
import '../data/entry_repository.dart';

class EntriesNotifier extends ChangeNotifier {
  EntriesNotifier(this._repository) {
    _entries.addAll(_repository.load());
  }

  final EntryRepository _repository;

  final List<Entry> _entries = [];

  List<Entry> get entries {
    return List.unmodifiable(_entries);
  }

  Entry? entryById(int id) {
    for (final entry in _entries) {
      if (entry.id == id) {
        return entry;
      }
    }
    return null;
  }

  void add({required String title, required String body, required Mood mood}) {
    _entries.add(
      Entry(
        id: _nextId(),
        title: title,
        body: body,
        date: DateTime.now(),
        mood: mood,
      ),
    );

    _repository.save(_entries);
    notifyListeners();
  }

  void update(Entry changed) {
    final index = _entries.indexWhere((entry) => entry.id == changed.id);

    if (index == -1) {
      return;
    }

    _entries[index] = changed;
    _repository.save(_entries);
    notifyListeners();
  }

  void delete(int id) {
    _entries.removeWhere((entry) => entry.id == id);

    _repository.save(_entries);
    notifyListeners();
  }

  int _nextId() {
    var largest = 0;

    for (final entry in _entries) {
      if (entry.id > largest) {
        largest = entry.id;
      }
    }

    return largest + 1;
  }
}
