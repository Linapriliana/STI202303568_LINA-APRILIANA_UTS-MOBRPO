import 'package:flutter/material.dart';
import '../models/event.dart';

class AddEventPage extends StatefulWidget {
  final Function(EventItem) onSave;
  const AddEventPage({Key? key, required this.onSave}) : super(key: key);

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _title = TextEditingController();
  final TextEditingController _desc = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String category = 'Seminar';

  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  void _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) setState(() => selectedTime = time);
  }

  void _save() {
    if (_formKey.currentState!.validate() &&
        selectedDate != null &&
        selectedTime != null) {
      final event = EventItem(
        title: _title.text,
        description: _desc.text,
        category: category,
        date: selectedDate!,
        time: selectedTime!.format(context),
      );
      widget.onSave(event);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Event berhasil disimpan')));
      _title.clear();
      _desc.clear();
      setState(() {
        selectedDate = null;
        selectedTime = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(labelText: 'Nama Event'),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: _desc,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
              ),
              DropdownButton<String>(
                value: category,
                onChanged: (v) => setState(() => category = v!),
                items: const [
                  DropdownMenuItem(value: 'Seminar', child: Text('Seminar')),
                  DropdownMenuItem(
                    value: 'Ulang Tahun',
                    child: Text('Ulang Tahun'),
                  ),
                  DropdownMenuItem(
                    value: 'Kegiatan Kampus',
                    child: Text('Kegiatan Kampus'),
                  ),
                ],
              ),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: _pickDate,
                    child: const Text('Pilih Tanggal'),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    selectedDate == null
                        ? ''
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                  ),
                ],
              ),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: _pickTime,
                    child: const Text('Pilih Waktu'),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    selectedTime == null ? '' : selectedTime!.format(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _save, child: const Text('Simpan')),
            ],
          ),
        ),
      ),
    );
  }
}
