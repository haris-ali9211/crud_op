part of 'post_bloc.dart';

@immutable
abstract class PostEvent {}

class PostInitialFetchEvents extends PostEvent{}

class PostAddEvent extends PostEvent{}