import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class EventItem {
  final String id;
  String title;
  String description;
  String category;
  DateTime date;
  String time;

  EventItem({
    String? id,
    required this.title,
    required this.description,
    required this.category,
    required this.date,
    required this.time,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'category': category,
    'date': date.toIso8601String(),
    'time': time,
  };

  factory EventItem.fromJson(Map<String, dynamic> json) => EventItem(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    category: json['category'],
    date: DateTime.parse(json['date']),
    time: json['time'],
  );

  String get formattedDate => DateFormat('dd MMM yyyy').format(date);
}
