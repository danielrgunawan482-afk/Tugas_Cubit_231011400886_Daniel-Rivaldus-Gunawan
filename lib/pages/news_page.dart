import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/news_cubit.dart';
import '../cubit/news_state.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {

  @override
  void initState() {
    super.initState();
    context.read<NewsCubit>().fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sport News"),
      ),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {

          if (state is NewsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is NewsLoaded) {
            return ListView.builder(
              itemCount: state.news.length,
              itemBuilder: (context, index) {

                final news = state.news[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Column(
                    children: [

                      news.image.isNotEmpty
                          ? Image.network(news.image)
                          : const SizedBox(),

                      ListTile(
                        title: Text(news.title),
                        subtitle: Text(news.description),
                      ),
                    ],
                  ),
                );
              },
            );
          }

         if (state is NewsError) {
  return Center(
    child: Text(state.message),
  );
}

          return const SizedBox();
        },
      ),
    );
  }
}