part of 'news_cubit.dart';

sealed class NewsState {
    NewsState();
}

class NewsLoading extends NewsState {}

class NewsSuccess extends NewsState {
    final List<Map<String, dynamic>> articles;
    NewsSuccess(this.articles);
}

class ErrorStatus extends NewsState {
    final String message;
    ErrorStatus(this.message);
}