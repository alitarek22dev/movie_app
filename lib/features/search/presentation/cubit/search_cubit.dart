import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/search_repository.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepository searchRepository;
  Timer? _debounce;

  SearchCubit({
    required this.searchRepository,
  }) : super(SearchInitial());

  /// Debounces user typing before triggering a search query.
  void onQueryChanged(String query) {
    _debounce?.cancel();

    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      if (!isClosed) {
        emit(SearchInitial());
      }
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 300), () {
      searchMovies(trimmed);
    });
  }

  Future<void> searchMovies(String query) async {
    _debounce?.cancel();

    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      if (!isClosed) {
        emit(SearchInitial());
      }
      return;
    }

    try {
      if (!isClosed) {
        emit(SearchLoading());
      }

      final movies = await searchRepository.searchMovies(trimmed);
      if (isClosed) return;

      if (movies.isEmpty) {
        emit(SearchEmpty(query: trimmed));
      } else {
        emit(SearchLoaded(movies: movies, query: trimmed));
      }
    } catch (_) {
      if (!isClosed) {
        emit(SearchError('Failed to search movies. Please try again.'));
      }
    }
  }

  void clearSearch() {
    _debounce?.cancel();
    if (!isClosed) {
      emit(SearchInitial());
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
