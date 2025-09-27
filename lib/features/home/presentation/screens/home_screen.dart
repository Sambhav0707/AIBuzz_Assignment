import 'package:aibuzz_assignment/core/common/widgets/snackbar.dart';
import 'package:aibuzz_assignment/core/common/cubit/auth_cubit.dart';
import 'package:aibuzz_assignment/core/services/database_helper.dart';
import 'package:aibuzz_assignment/core/services/get_storage_service.dart';
import 'package:aibuzz_assignment/features/home/bloc/home_bloc.dart';
import 'package:aibuzz_assignment/features/home/presentation/widgets/enhanced_news_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    debugPrint('=== HOME SCREEN LOGS ===');
    debugPrint('HomeScreen initState called');
    debugPrint('Triggering GetNewsEvent');
    context.read<HomeBloc>().add(GetNewsEvent());

    // Add scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingMore && !_isRefreshing) {
        debugPrint('🔄 Reached bottom, loading more news...');
        _isLoadingMore = true;
        context.read<HomeBloc>().add(GetMoreNewsEvent());
      }
    }
  }

  // ### CHANGE THIS #### - Handle refresh functionality
  Future<void> _onRefresh() async {
    debugPrint('🔄 Refresh triggered');
    setState(() {
      _isRefreshing = true;
    });

    // Reset pagination state
    _isLoadingMore = false;

    // Trigger fresh news load
    context.read<HomeBloc>().add(GetNewsEvent());

    // Wait for the refresh to complete
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isRefreshing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              _onRefresh();
            },
            icon: const Icon(Icons.refresh),
          ),

          IconButton(
            onPressed: () {
              debugPrint('🔖 Navigating to bookmarks');
              Navigator.pushNamed(context, '/bookmarks');
            },
            icon: const Icon(Icons.bookmark),
          ),

          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder:
                    (context) => AlertDialog(
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            GetStorageService.clearCredentials();
                            DatabaseHelper().clearAllBookmarks();
                            context.read<AuthCubit>().logout();
                            Navigator.of(context).pop();
                          },
                          child: const Text('Logout'),
                        ),
                      ],
                      title: const Text('Logout'),
                      content: const Text('Are you sure you want to logout?'),
                    ),
              );
              // GetStorageService.clearCredentials();
              // DatabaseHelper().clearAllBookmarks();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: BlocListener<HomeBloc, HomeState>(
          listener: (context, state) {
            debugPrint('=== HOME SCREEN LISTENER LOGS ===');
            debugPrint('State changed: ${state.runtimeType}');

            if (state is HomeLoaded) {
              debugPrint('HomeLoaded state received');
              debugPrint('News status: ${state.news.status}');
              debugPrint('News totalResults: ${state.news.totalResults}');
              debugPrint('News articles count: ${state.news.results.length}');

              // Reset loading flags
              _isLoadingMore = false;
              _isRefreshing = false;

              if (state.news.status == 'ok' || state.news.status == 'success') {
                debugPrint('✅ Showing success snackbar');
                SnackbarWidget.showSuccess(
                  context,
                  message:
                      _isRefreshing
                          ? 'News refreshed successfully'
                          : 'News loaded successfully',
                );
              } else {
                debugPrint('❌ News status is not ok, showing error snackbar');
                SnackbarWidget.showError(
                  context,
                  message: 'Failed to load news',
                );
              }
            } else if (state is HomeLoadingMore) {
              debugPrint('🔄 HomeLoadingMore state received');
              // Keep loading more flag true
            } else if (state is HomeError) {
              debugPrint('❌ HomeError state received: ${state.message}');
              _isLoadingMore = false; // Reset on error
              _isRefreshing = false; // Reset refresh flag on error
              SnackbarWidget.showError(
                context,
                message: 'Error: ${state.message}',
              );
            } else if (state is HomeLoading) {
              debugPrint('🔄 HomeLoading state received');
              // Don't reset refresh flag here as it might be initial load
            } else {
              debugPrint('Other state: ${state.runtimeType}');
            }
          },
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              debugPrint('=== HOME SCREEN BUILDER LOGS ===');
              debugPrint('Building with state: ${state.runtimeType}');

              if (state is HomeLoading) {
                debugPrint('🔄 Rendering loading indicator');
                return const Center(child: CircularProgressIndicator());
              } else if (state is HomeLoaded) {
                debugPrint(
                  '📰 Rendering news list with ${state.news.results.length} articles',
                );
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount:
                        state.news.results.length + (_isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == state.news.results.length) {
                        // Loading indicator at the bottom
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final article = state.news.results[index];
                      return EnhancedNewsCard(
                        article: article,
                        onTap: () {
                          launchUrl(Uri.parse(article.link));
                        },
                      );
                    },
                  ),
                );
              } else if (state is HomeLoadingMore) {
                debugPrint(
                  '📰 Rendering news list with ${state.news.results.length} articles (loading more)',
                );
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount:
                        state.news.results.length +
                        1, // +1 for loading indicator
                    itemBuilder: (context, index) {
                      if (index == state.news.results.length) {
                        // Loading indicator at the bottom
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final article = state.news.results[index];
                      return EnhancedNewsCard(
                        article: article,
                        onTap: () {
                          launchUrl(Uri.parse(article.link));
                        },
                      );
                    },
                  ),
                );
              } else if (state is HomeError) {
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
                                context.read<HomeBloc>().add(GetNewsEvent());
                              },
                              child: const Text('Retry'),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Pull down to refresh',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }
              debugPrint('🏠 Rendering welcome screen');
              return const Center(child: Text('Welcome to News App'));
            },
          ),
        ),
      ),
    );
  }
}
