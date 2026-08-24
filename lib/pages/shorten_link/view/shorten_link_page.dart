import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shortlink/pages/shorten_link/view_model/shorten_link_view_model.dart';
import 'package:shortlink/ui/tokens/sl_spacing.dart';
import 'package:shortlink/ui/widgets/sl_scaffold.dart';
import 'package:shortlink/ui/widgets/sl_shortcut_history_card.dart';
import 'package:shortlink/ui/widgets/sl_skeleton.dart';
import 'package:shortlink/ui/widgets/sl_snackbar.dart';

class ShortenLinkPage extends StatefulWidget {
  const ShortenLinkPage({super.key});

  @override
  State<ShortenLinkPage> createState() => _ShortenLinkPageState();
}

class _ShortenLinkPageState extends State<ShortenLinkPage> {
  final _urlController = TextEditingController();

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  void _onShortenPressed(BuildContext context) {
    final url = _urlController.text.trim();
    if (url.isNotEmpty) {
      context.read<ShortenLinkViewModel>().shortenLink(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ShortenLinkViewModel()..loadHistory(),
      child: BlocConsumer<ShortenLinkViewModel, ShortenLinkState>(
        listener: (context, state) {
          if (state is ShortenLinkErrorState) {
            SlSnackBar.show(
              context,
              state.errorMessage,
              type: SlSnackBarType.error,
            );
          } else if (state is ShortenLinkSuccessState &&
              state.shortenedLink?.isNotEmpty == true) {
            SlSnackBar.show(
              context,
              'Shortened Link: ${state.shortenedLink}',
              type: SlSnackBarType.success,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is ShortenLinkLoadingState;
          final history = switch (state) {
            ShortenLinkSuccessState(:final history) => history,
            ShortenLinkErrorState(:final history) => history,
            _ => null,
          };
          final isHistoryEmpty = history == null || history.isEmpty;

          return SlScaffold(
            title: 'Shorten Link',
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: SlSpacing.xs,
              children: [
                Text(
                  'Enter a URL to shorten',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Row(
                  spacing: SlSpacing.xs,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _urlController,
                        decoration: const InputDecoration(
                          hintText: 'https://site.com',
                        ),
                        onSubmitted: (_) => _onShortenPressed(context),
                      ),
                    ),
                    IconButton(
                      icon: isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.arrow_forward),
                      onPressed: isLoading
                          ? null
                          : () => _onShortenPressed(context),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'History',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      tooltip: 'Clear history',
                      onPressed: isHistoryEmpty
                          ? null
                          : () => context
                                .read<ShortenLinkViewModel>()
                                .clearHistory(),
                    ),
                  ],
                ),
                if (isLoading) ...{
                  Expanded(
                    child: ListView.separated(
                      itemCount: 3,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: SlSpacing.xs),
                      itemBuilder: (context, index) => const Card(
                        margin: EdgeInsets.zero,
                        child: Padding(
                          padding: EdgeInsets.all(SlSpacing.xs),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: SlSpacing.xs2,
                            children: [
                              SlSkeleton(height: 12, width: 160),
                              SlSkeleton(height: 16, width: 200),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                } else ...{
                  if (isHistoryEmpty) ...{
                    const Text('No history available.'),
                  } else ...{
                    Expanded(
                      child: ListView.separated(
                        itemCount: history.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: SlSpacing.xs),
                        itemBuilder: (context, index) => ShortcutHistoryCard(
                          // Keyed by alias so Flutter tracks each card by
                          // identity, not list position, when the history
                          // reorders after a new entry is saved.
                          key: ValueKey(history[index].alias),
                          entry: history[index],
                        ),
                      ),
                    ),
                  },
                },
              ],
            ),
          );
        },
      ),
    );
  }
}
