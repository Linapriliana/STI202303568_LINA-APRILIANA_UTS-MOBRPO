import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/event.dart';

class StorageService {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/events.json');
  }

  Future<List<EventItem>> loadEvents() async {
    try {
      final file = await _localFile;
      if (!await file.exists()) return [];
      final contents = await file.readAsString();
      final List<dynamic> jsonData = jsonDecode(contents);
      return jsonData.map((e) => EventItem.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveEvents(List<EventItem> events) async {
    final file = await _localFile;
    final data = jsonEncode(events.map((e) => e.toJson()).toList());
    await file.writeAsString(data);
  }
}
