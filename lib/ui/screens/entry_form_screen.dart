import 'package:material_ui/material_ui.dart';

import '../../data/entry.dart';
import '../../logic/entries_notifier.dart';
import '../widgets/mood_icon.dart';

class EntryFormScreen extends StatefulWidget {
  const EntryFormScreen({super.key, required this.notifier, this.entry});

  final EntriesNotifier notifier;
  final Entry? entry;

  @override
  State<EntryFormScreen> createState() => _EntryFormScreenState();
}

class _EntryFormScreenState extends State<EntryFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  late Mood _mood;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(text: widget.entry?.title);

    _bodyController = TextEditingController(text: widget.entry?.body);

    _mood = widget.entry?.mood ?? Mood.happy;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  String? _validateTitle(String? value) {
    final title = value?.trim() ?? '';

    if (title.isEmpty) {
      return 'Please enter a title.';
    }

    return null;
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final title = _titleController.text.trim();
      final body = _bodyController.text.trim();
      final entry = widget.entry;

      if (entry == null) {
        widget.notifier.add(title: title, body: body, mood: _mood);
      } else {
        widget.notifier.update(
          Entry(
            id: entry.id,
            title: title,
            body: body,
            date: entry.date,
            mood: _mood,
          ),
        );
      }

      Navigator.pop(context);
    }
  }

  Widget _moodChip(Mood mood) {
    return ChoiceChip(
      avatar: Icon(moodIcon(mood), size: 18),
      label: Text(mood.label),
      showCheckmark: false,
      selected: _mood == mood,
      onSelected: (_) {
        setState(() {
          _mood = mood;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.entry == null ? 'New entry' : 'Edit entry'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              validator: _validateTitle,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _bodyController,
              decoration: const InputDecoration(
                labelText: 'What happened today?',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),
            Text('Mood', style: text.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                _moodChip(Mood.happy),
                _moodChip(Mood.okay),
                _moodChip(Mood.sad),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
