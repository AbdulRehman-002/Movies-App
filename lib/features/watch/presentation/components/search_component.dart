import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/features/watch/presentation/bloc/watch_bloc.dart';
import 'package:movies/features/watch/presentation/components/movie_container.dart';
import 'package:nb_utils/nb_utils.dart';

class SearchComponent extends StatelessWidget {
  const SearchComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchBloc, WatchState>(
      builder: (context, state) {
        if (state is WatchLoaded) {
          if (state.searchResults.isEmpty) {
            return Center(
              child: Text(
                "No movies to show",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            );
          }

          return ListView.separated(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            itemCount: state.searchResults.length,
            itemBuilder: (context, index) {
              return MovieContainer(movie: state.searchResults[index]);
            },
            separatorBuilder: (context, index) => 20.height,
          );
        }

        return const Center(child: CircularProgressIndicator.adaptive());
      },
    );
  }
}
