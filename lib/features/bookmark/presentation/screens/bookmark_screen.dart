import 'package:aibuzz_assignment/core/common/widgets/snackbar.dart';
import 'package:aibuzz_assignment/features/bookmark/bloc/bookmark_bloc.dart';
import 'package:aibuzz_assignment/features/bookmark/presentation/widgets/bookmark_card.dart';
import 'package:aibuzz_assignment/features/home/presentation/widgets/enhanced_news_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  bool _hasLoadedBookmarks = false;

  @override
  void initState() {
    super.initState();
    debugPrint('=== BOOKMARK SCREEN LOGS ===');
    debugPrint('BookmarkScreen initState called');
    debugPrint('Loading bookmarks...');
    context.read<BookmarkBloc>().add(LoadBookmarksEvent());
  }

  // ### CHANGE THIS #### - Handle refresh functionality
  Future<void> _onRefresh() async {
    debugPrint('🔄 Bookmark refresh triggered');
    context.read<BookmarkBloc>().add(LoadBookmarksEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          BlocBuilder<BookmarkBloc, BookmarkState>(
            builder: (context, state) {
              if (state is BookmarkLoaded && state.bookmarks.isNotEmpty) {
                return PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'clear') {
                      _showClearDialog();
                    }
                  },
                  itemBuilder:
                      (context) => [
                        const PopupMenuItem(
                          value: 'clear',
                          child: Row(
                            children: [
                              Icon(Icons.clear_all, color: Colors.red),
                              SizedBox(width: 8),
                              Text('Clear All'),
                            ],
                          ),
                        ),
                      ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocListener<BookmarkBloc, BookmarkState>(
        listener: (context, state) {
          debugPrint('=== BOOKMARK SCREEN LISTENER LOGS ===');
          debugPrint('State changed: ${state.runtimeType}');

          if (state is BookmarkLoaded) {
            debugPrint('BookmarkLoaded state received');
            debugPrint('Bookmarks count: ${state.bookmarks.length}');
            _hasLoadedBookmarks = true;
          } else if (state is BookmarkError) {
            debugPrint('❌ BookmarkError state received: ${state.message}');
            SnackbarWidget.showError(
              context,
              message: 'Error: ${state.message}',
            );
          }
        },
        child: BlocBuilder<BookmarkBloc, BookmarkState>(
          // buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            debugPrint('=== BOOKMARK SCREEN BUILDER LOGS ===');
            debugPrint('Building with state: ${state.runtimeType}');

            if (state is BookmarkLoading) {
              debugPrint('🔄 Rendering loading indicator');
              return const Center(child: CircularProgressIndicator());
            } else if (state is BookmarkStatusChecked) {
              debugPrint(
                '🔍 BookmarkStatusChecked state - ignoring, this should not affect bookmark list',
              );
              // If we've already loaded bookmarks, show them instead of loading state
              if (_hasLoadedBookmarks) {
                debugPrint(
                  '🔍 Bookmarks already loaded, showing them instead of loading state',
                );
                // Get the current bookmarks from the bloc and show them
                final currentState = context.read<BookmarkBloc>().state;
                if (currentState is BookmarkLoaded) {
                  return RefreshIndicator(
                    onRefresh: _onRefresh,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: currentState.bookmarks.length,
                      itemBuilder: (context, index) {
                        final article = currentState.bookmarks[index];
                        return BookmarkCard(
                          article: article,
                          onTap: () {
                            launchUrl(Uri.parse(article.link));
                          },
                        );
                      },
                    ),
                  );
                }
              }
              return const Center(child: Text('Loading bookmarks...'));
            } else if (state is BookmarkLoaded) {
              debugPrint(
                '📚 Rendering bookmarks list with ${state.bookmarks.length} items',
              );

              if (state.bookmarks.isEmpty) {
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height - 100,
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.bookmark_border,
                              size: 64,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'No bookmarks yet',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Pull down to refresh',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.bookmarks.length,
                  itemBuilder: (context, index) {
                    final article = state.bookmarks[index];
                    return BookmarkCard(
                      onBookmarkTap: () {
                        context.read<BookmarkBloc>().add(
                          RemoveBookmarkEvent(link: article.link),
                        );
                      },
                      article: article,
                      onTap: () {
                        launchUrl(Uri.parse(article.link));
                      },
                    );
                  },
                ),
              );
            } else if (state is BookmarkError) {
              debugPrint('❌ Rendering error screen: ${state.message}');
              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height - 100,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Error: ${state.message}',
                            style: const TextStyle(fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              debugPrint('🔄 Retry button pressed');
                              context.read<BookmarkBloc>().add(
                                LoadBookmarksEvent(),
                              );
                            },
                            child: const Text('Retry'),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Pull down to refresh',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            } else {
              debugPrint('🏠 Rendering initial screen');
              return const Center(child: Text('Loading bookmarks...'));
            }

            // return const Center(child: Text('Loading bookmarks sambhav'));
          },
        ),
      ),
    );
  }

  void _showClearDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Clear All Bookmarks'),
            content: const Text(
              'Are you sure you want to clear all bookmarks? This action cannot be undone.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  context.read<BookmarkBloc>().add(ClearAllBookmarksEvent());
                  SnackbarWidget.showSuccess(
                    context,
                    message: 'All bookmarks cleared',
                  );
                },
                child: const Text('Clear', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );
  }
}
