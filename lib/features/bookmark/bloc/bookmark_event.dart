part of 'bookmark_bloc.dart';

@immutable
sealed class BookmarkEvent {}

final class LoadBookmarksEvent extends BookmarkEvent {}

final class AddBookmarkEvent extends BookmarkEvent {
  final NewsArticle article;
  AddBookmarkEvent({required this.article});
}

final class RemoveBookmarkEvent extends BookmarkEvent {
  final String link;
  RemoveBookmarkEvent({required this.link});
}

final class CheckBookmarkStatusEvent extends BookmarkEvent {
  final String link;
  CheckBookmarkStatusEvent({required this.link});
}

final class ClearAllBookmarksEvent extends BookmarkEvent {}
