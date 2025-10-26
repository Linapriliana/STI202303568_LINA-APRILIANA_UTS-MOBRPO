import 'package:flutter/material.dart';
import 'models/event.dart';
import 'pages/add_event_page.dart';
import 'pages/event_detail_page.dart';
import 'pages/media_page.dart';
import 'services/storage_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final StorageService storage = StorageService();
  List<EventItem> events = [];

  @override
  void initState() {
    super.initState();
    loadEvents();
  }

  Future<void> loadEvents() async {
    final data = await storage.loadEvents();
    setState(() => events = data);
  }

  void addEvent(EventItem event) async {
    setState(() => events.add(event));
    await storage.saveEvents(events);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Event Disimpan!')));
  }

  void deleteEvent(String id) async {
    setState(() => events.removeWhere((e) => e.id == id));
    await storage.saveEvents(events);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Event Planner',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('My Event Planner'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.list), text: 'Daftar Event'),
                Tab(icon: Icon(Icons.add), text: 'Tambah Event'),
                Tab(icon: Icon(Icons.perm_media), text: 'Media'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              // Daftar Event
              ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) {
                  final e = events[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      title: Text(e.title),
                      subtitle: Text(
                        '${e.category} - ${e.formattedDate} ${e.time}',
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EventDetailPage(event: e),
                        ),
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'hapus') {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Hapus Event?'),
                                content: const Text(
                                  'Yakin ingin menghapus event ini?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Batal'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      deleteEvent(e.id);
                                      Navigator.pop(context);
                                    },
                                    child: const Text('Hapus'),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'hapus',
                            child: Text('Hapus'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              // Tambah Event
              AddEventPage(onSave: addEvent),

              // Media
              const MediaPage(),
            ],
          ),
        ),
      ),
    );
  }
}
