import 'package:cinetopia/app/models/movie.dart';
import 'package:cinetopia/app/services/search_movies_service.dart';

class SearchMoviesViewmodel {
  List<Movie> _moviesList = <Movie>[];

  Future<List<Movie>> getPopularMovies() async {
    final SearchMoviesService service =
        SearchPopularMoviesService(); //Construindo o serviço como algo genérico chamando o "SearchMovieService", mas utilizando algo especifico para viewmodel de "SearchPopularMoviesService"
    _moviesList = await service.getMovies();
    return _moviesList;
  }

  Future<List<Movie>> getMoviesByQuery(String query) async {
    if (query.isEmpty) {
      _moviesList =
          await getPopularMovies(); // Retorna a lista atual se a query estiver vazia
    } else {
      final SearchMoviesService service = SearchForMovie(
        query: query,
      ); //Construindo o serviço como algo genérico chamando o "SearchMovieService", mas utilizando algo especifico para viewmodel de "SearchForMovie"
      _moviesList = await service.getMovies();
    }
    return _moviesList;
  }

  List<Movie> get moviesList =>
      _moviesList; // Privando a lita de filmes para não permitir a edição;
}
