part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class HomeLoaded extends HomeState {
  final NewsModel news;
  HomeLoaded({required this.news});
}

final class HomeLoadingMore extends HomeState {
  final NewsModel news;
  HomeLoadingMore({required this.news});
}

final class HomeError extends HomeState {
  final String message;
  HomeError({required this.message});
}
