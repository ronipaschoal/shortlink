part of 'shorten_link_view_model.dart';

abstract class ShortenLinkState {}

class ShortenLinkInitialState extends ShortenLinkState {}

class ShortenLinkLoadingState extends ShortenLinkState {}

class ShortenLinkSuccessState extends ShortenLinkState {
  final String? shortenedLink;
  final List<ShortcutEntry> history;

  ShortenLinkSuccessState(this.shortenedLink, this.history);
}

class ShortenLinkErrorState extends ShortenLinkState {
  final String errorMessage;
  final List<ShortcutEntry> history;

  ShortenLinkErrorState(this.errorMessage, this.history);
}
