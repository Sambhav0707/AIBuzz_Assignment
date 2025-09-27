import 'package:aibuzz_assignment/features/home/data/models/news_model.dart';
import 'package:aibuzz_assignment/features/home/data/repository/news_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final NewsRepository newsRepository;
  HomeBloc({required this.newsRepository}) : super(HomeInitial()) {
    on<GetNewsEvent>((event, emit) async {
      try {
        debugPrint('=== HOME BLOC LOGS ===');
        debugPrint('GetNewsEvent triggered');
        debugPrint('Emitting HomeLoading state');
        emit(HomeLoading());

        debugPrint('Calling newsRepository.getNews()');
        final news = await newsRepository.getNews();

        debugPrint('News received from repository');
        debugPrint('News status: ${news.status}');
        debugPrint('News totalResults: ${news.totalResults}');
        debugPrint('News results count: ${news.results.length}');

        debugPrint('Emitting HomeLoaded state');
        emit(HomeLoaded(news: news));
        debugPrint('✅ HomeBloc: Successfully loaded news');
      } catch (e, stackTrace) {
        debugPrint('❌ HomeBloc Error: $e');
        debugPrint('Stack trace: $stackTrace');
        debugPrint('Emitting HomeError state');
        emit(HomeError(message: e.toString()));
      }
    });

    on<GetMoreNewsEvent>((event, emit) async {
      try {
        debugPrint('=== HOME BLOC PAGINATION LOGS ===');
        debugPrint('GetMoreNewsEvent triggered');

        final currentState = state;
        if (currentState is HomeLoaded) {
          debugPrint(
            'Current articles count: ${currentState.news.results.length}',
          );
          debugPrint('Loading more news...');

          // Emit loading more state
          emit(HomeLoadingMore(news: currentState.news));

          // Get more news
          final moreNews = await newsRepository.getMoreNews(
            currentState.news.nextPage,
          );
          debugPrint('More news received: ${moreNews.results.length} articles');

          // Merge results
          final mergedResults = [
            ...currentState.news.results,
            ...moreNews.results,
          ];

          final mergedNews = NewsModel(
            status: moreNews.status,
            totalResults: moreNews.totalResults,
            results: mergedResults,
            nextPage: moreNews.nextPage,
          );

          debugPrint(
            '✅ Merged results: ${mergedResults.length} total articles',
          );
          emit(HomeLoaded(news: mergedNews));
        }
      } catch (e, stackTrace) {
        debugPrint('❌ HomeBloc Pagination Error: $e');
        debugPrint('Stack trace: $stackTrace');

        // Revert to previous state on error
        final currentState = state;
        if (currentState is HomeLoadingMore) {
          emit(HomeLoaded(news: currentState.news));
        }
        emit(HomeError(message: e.toString()));
      }
    });
  }
}
