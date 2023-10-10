part of 'post_bloc.dart';

@immutable
abstract class PostState {}

class PostInitial extends PostState {}

abstract class PostActionState extends PostState {}

class PostFetchingLoadingState extends PostState {}

class PostFetchingErrorState extends PostState {}

class PostFetchingSuccessFulState extends PostState {
  final List<PostDataUiModel> posts;

  PostFetchingSuccessFulState({required this.posts});
}


class PostAddSuccessState extends PostActionState{}

class PostAddErrorState extends PostActionState{}