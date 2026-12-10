import 'package:material_ui/material_ui.dart';

import '../entry.dart';
import 'mood_icon.dart';

/// One entry in the home screen's list: a Card with a ListTile inside.
///
/// Like week 4's buttons, it doesn't know what a tap does. It calls `onTap`,
/// and whoever built the card decides.
class EntryCard extends StatelessWidget {
  const EntryCard({super.key, required this.entry, required this.onTap});

  /// The entry this card shows.
  final Entry entry;

  /// Called when the user taps the card.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(moodIcon(entry.mood)),
        title: Text(entry.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(formatDate(entry.date)),
        trailing: Text(entry.mood.label),
        onTap: onTap,
      ),
    );
  }
}
