import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:crud/features/posts/models/post_data_model.dart';
import 'package:crud/features/posts/repos/post_repo.dart';
import 'package:meta/meta.dart';

part 'post_event.dart';

part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  PostBloc() : super(PostInitial()) {
    on<PostInitialFetchEvents>(postInitialFetchEvents);
    on<PostAddEvent>(postAddEvent);
  }

  FutureOr<void> postInitialFetchEvents(
      PostInitialFetchEvents event, Emitter<PostState> emit) async {
    emit(PostFetchingLoadingState());
    List<PostDataUiModel> posts = await PostRepo.fetchPost();
    emit(PostFetchingSuccessFulState(posts: posts));
  }

  FutureOr<void> postAddEvent(PostAddEvent event, Emitter<PostState> emit) async{
    bool success = await PostRepo.addPost();
    print(success);
    if(success){
      emit(PostAddSuccessState());
    }else{
      emit(PostAddErrorState());
    }
  }
}
