import 'package:material_ui/material_ui.dart';

import '../../data/entry.dart';
import '../../data/weather.dart';
import '../../logic/entries_notifier.dart';
import '../../logic/entry_queries.dart';
import '../widgets/entry_card.dart';
import '../widgets/weather_line.dart';
import 'entry_detail_screen.dart';
import 'entry_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.name,
    required this.notifier,
    required this.loadWeather,
  });

  final String name;
  final EntriesNotifier notifier;
  final WeatherLoader loadWeather;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  SortOrder _order = SortOrder.newestFirst;

  void _openEntry(Entry entry) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) =>
            EntryDetailScreen(notifier: widget.notifier, entryId: entry.id),
      ),
    );
  }

  void _openAddEntry() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => EntryFormScreen(notifier: widget.notifier),
      ),
    );
  }

  Widget _buildEntries() {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final visible = sortEntries(
      searchEntries(widget.notifier.entries, _query),
      _order,
    );

    if (visible.isEmpty) {
      return Center(
        child: Text(
          'No entries match your search.',
          style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: visible.length,
      itemBuilder: (context, index) {
        final entry = visible[index];
        return EntryCard(entry: entry, onTap: () => _openEntry(entry));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Roznamcha'),
        actions: [
          PopupMenuButton<SortOrder>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
            initialValue: _order,
            onSelected: (order) {
              setState(() {
                _order = order;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: SortOrder.newestFirst,
                child: Text('Newest first'),
              ),
              PopupMenuItem(
                value: SortOrder.oldestFirst,
                child: Text('Oldest first'),
              ),
              PopupMenuItem(
                value: SortOrder.titleAToZ,
                child: Text('Title A to Z'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              'Hi, ${widget.name}',
              style: text.headlineSmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: WeatherLine(loadWeather: widget.loadWeather),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search your entries',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListenableBuilder(
              listenable: widget.notifier,
              builder: (context, child) => _buildEntries(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddEntry,
        tooltip: 'Add an entry',
        child: const Icon(Icons.add),
      ),
    );
  }
}
