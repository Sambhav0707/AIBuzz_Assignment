part of 'bookmark_bloc.dart';

@immutable
sealed class BookmarkState {}

final class BookmarkInitial extends BookmarkState {}

final class BookmarkLoading extends BookmarkState {}

final class BookmarkLoaded extends BookmarkState {
  final List<NewsArticle> bookmarks;
  BookmarkLoaded({required this.bookmarks});
}

final class BookmarkError extends BookmarkState {
  final String message;
  BookmarkError({required this.message});
}

final class BookmarkStatusChecked extends BookmarkState {
  final bool isBookmarked;
  BookmarkStatusChecked({required this.isBookmarked});
}
