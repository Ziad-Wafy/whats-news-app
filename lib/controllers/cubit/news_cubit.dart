import 'package:api_app/services/NewsAPI_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> 
{
  final NewsapiServices newsapiServices; // We need it to call the API

  NewsCubit(this.newsapiServices) : super(NewsLoading());

  Future<void> loadNews(String category) async
  {
    try{
      emit(NewsLoading());
      final articles = await newsapiServices.getTopHeadlines(category);
      emit (NewsSuccess(articles));
    }
    catch(e){
      emit (ErrorStatus(e.toString()));
    }
  }
}