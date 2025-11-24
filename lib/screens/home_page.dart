import 'package:api_app/controllers/cubit/news_cubit.dart';
import 'package:api_app/services/NewsAPI_services.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewsCubit(NewsapiServices(dio: Dio()))..loadNews('technology'),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'What\'s News',
            style: TextStyle(fontFamily: 'Times New Roman', fontSize: 24),
          ),
        ),
        body: BlocBuilder<NewsCubit, NewsState>(
          builder: (context, state) {
            if (state is NewsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is NewsSuccess) {
              final articles = state.articles;
              return RefreshIndicator(
                onRefresh: () async {                                         //  
                  await context.read<NewsCubit>().loadNews('technology');     //  How AI made it asyn - await function  
                },                                                            //
                child: ListView.builder(
                  itemCount: articles.length,
                  itemBuilder: (context, index) {
                    final article = articles[index];
                    return ListTile(
                      title: Text(article['title'] ?? 'No Title'),
                      subtitle: Text(article['description'] ?? 'No Subtitle'),
                    );
                  },
                ),
              );
            } else if (state is ErrorStatus) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return const Center(child: Text('Press the reload button to load the newest news'));
          },
        ),
        floatingActionButton: BlocBuilder<NewsCubit, NewsState>(                                                                   //           
          builder: (context, state) {                                                                                              //                           
            final isLoading = state is NewsLoading;                                                                                //                                             
            return FloatingActionButton(                                                                                           //                                                         
              onPressed: isLoading ? null : () => context.read<NewsCubit>().loadNews('technology'),                                //                                                                             
              child: isLoading                                                                                                     //   How AI modified to show loading indicator                                                                                                    
                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) //                                                                                                                                
                  : const Icon(Icons.refresh),                                                                                     //                                                                                                                 
            );                                                                                                                     //                                                                                                                                   
          },                                                                                                                       //                                                                                                                                                                   
        ),
      ),
    );
  }
}