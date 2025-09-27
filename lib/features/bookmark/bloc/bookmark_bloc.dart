import 'package:aibuzz_assignment/core/services/database_helper.dart';
import 'package:aibuzz_assignment/features/home/data/models/news_model.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'bookmark_event.dart';
part 'bookmark_state.dart';

class BookmarkBloc extends Bloc<BookmarkEvent, BookmarkState> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  BookmarkBloc() : super(BookmarkInitial()) {
    on<LoadBookmarksEvent>((event, emit) async {
      try {
        debugPrint('=== BOOKMARK BLOC LOGS ===');
        debugPrint('LoadBookmarksEvent triggered');
        emit(BookmarkLoading());

        final bookmarks = await _databaseHelper.getAllBookmarks();
        debugPrint('✅ Loaded ${bookmarks.length} bookmarks');
        emit(BookmarkLoaded(bookmarks: bookmarks));
      } catch (e, stackTrace) {
        debugPrint('❌ BookmarkBloc Error: $e');
        debugPrint('Stack trace: $stackTrace');
        emit(BookmarkError(message: e.toString()));
      }
    });

    on<AddBookmarkEvent>((event, emit) async {
      try {
        debugPrint('=== BOOKMARK BLOC LOGS ===');
        debugPrint('AddBookmarkEvent triggered for: ${event.article.title}');

        final result = await _databaseHelper.addBookmark(event.article);
        if (result > 0) {
          debugPrint('✅ Bookmark added successfully');
          // Reload bookmarks to update the list
          add(LoadBookmarksEvent());
        } else {
          emit(BookmarkError(message: 'Failed to add bookmark'));
        }
      } catch (e, stackTrace) {
        debugPrint('❌ BookmarkBloc Add Error: $e');
        debugPrint('Stack trace: $stackTrace');
        emit(BookmarkError(message: e.toString()));
      }
    });

    on<RemoveBookmarkEvent>((event, emit) async {
      try {
        debugPrint('=== BOOKMARK BLOC LOGS ===');
        debugPrint('RemoveBookmarkEvent triggered for link: ${event.link}');

        final result = await _databaseHelper.removeBookmark(event.link);
        if (result > 0) {
          debugPrint('✅ Bookmark removed successfully');
          // Reload bookmarks to update the list
          add(LoadBookmarksEvent());
         
        } else {
          emit(BookmarkError(message: 'Failed to remove bookmark'));
        }
      } catch (e, stackTrace) {
        debugPrint('❌ BookmarkBloc Remove Error: $e');
        debugPrint('Stack trace: $stackTrace');
        emit(BookmarkError(message: e.toString()));
      }
    });

    on<CheckBookmarkStatusEvent>((event, emit) async {
      try {
        debugPrint('=== BOOKMARK BLOC LOGS ===');
        debugPrint(
          'CheckBookmarkStatusEvent triggered for link: ${event.link}',
        );

        final isBookmarked = await _databaseHelper.isBookmarked(event.link);
        debugPrint('✅ Bookmark status: $isBookmarked');
        emit(BookmarkStatusChecked(isBookmarked: isBookmarked));
      } catch (e, stackTrace) {
        debugPrint('❌ BookmarkBloc Check Error: $e');
        debugPrint('Stack trace: $stackTrace');
        emit(BookmarkError(message: e.toString()));
      }
    });

    on<ClearAllBookmarksEvent>((event, emit) async {
      try {
        debugPrint('=== BOOKMARK BLOC LOGS ===');
        debugPrint('ClearAllBookmarksEvent triggered');

        final result = await _databaseHelper.clearAllBookmarks();
        if (result >= 0) {
          debugPrint('✅ All bookmarks cleared');
          emit(BookmarkLoaded(bookmarks: []));
        } else {
          emit(BookmarkError(message: 'Failed to clear bookmarks'));
        }
      } catch (e, stackTrace) {
        debugPrint('❌ BookmarkBloc Clear Error: $e');
        debugPrint('Stack trace: $stackTrace');
        emit(BookmarkError(message: e.toString()));
      }
    });
  }
}
