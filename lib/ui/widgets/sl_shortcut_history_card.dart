import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';
import 'package:shortlink/ui/tokens/sl_spacing.dart';
import 'package:shortlink/ui/widgets/sl_snackbar.dart';

/// Displays one [ShortcutEntry] from the shorten-link history: the original
/// URL, the shortened URL, and a button to copy the shortened URL.
///
/// Example:
/// ```dart
/// ListView.separated(
///   itemCount: history.length,
///   separatorBuilder: (context, index) => const SizedBox(height: SlSpacing.xs),
///   itemBuilder: (context, index) => ShortcutHistoryCard(entry: history[index]),
/// )
/// ```
class ShortcutHistoryCard extends StatelessWidget {
  final ShortcutEntry entry;

  const ShortcutHistoryCard({super.key, required this.entry});

  Future<void> _copyToClipboard(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: entry.shortUrl));
    if (!context.mounted) return;
    SlSnackBar.show(context, 'Copied to clipboard');
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(SlSpacing.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: SlSpacing.xs2,
          children: [
            Text(
              entry.originalUrl,
              style: const TextStyle(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
              children: [
                Expanded(
                  child: SelectableText(
                    entry.shortUrl,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: SlColors.info,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy, size: 18),
                  tooltip: 'Copy short link',
                  onPressed: () => _copyToClipboard(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
