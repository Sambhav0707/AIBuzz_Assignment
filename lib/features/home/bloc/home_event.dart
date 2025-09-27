part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

final class GetNewsEvent extends HomeEvent {}

final class GetMoreNewsEvent extends HomeEvent {}
