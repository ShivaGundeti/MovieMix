import 'package:movies_app/models/movie_model.dart';

class MovieService {
  static final List<Movie> movies = [
    Movie(
      id: '1',
      title: 'The Dark Knight',
      description:
          'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.',
      imageUrl: 'assets/images/dark_knight.jpg',
      backdropUrl: 'assets/images/dark_knight.jpg',
      genres: ['Action', 'Crime', 'Drama'],
      rating: 9.0,
      year: 2008,
      director: 'Christopher Nolan',
      cast: ['Christian Bale', 'Heath Ledger', 'Aaron Eckhart'],
      duration: const Duration(hours: 2, minutes: 32),
      ageRating: 'PG-13',
      isTrending: true,
    ),
    Movie(
      id: '2',
      title: 'Inception',
      description:
          'A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.',
      imageUrl: 'assets/images/inception.jpg',
      backdropUrl: 'assets/images/inception.jpg',
      genres: ['Action', 'Sci-Fi', 'Thriller'],
      rating: 8.8,
      year: 2010,
      director: 'Christopher Nolan',
      cast: ['Leonardo DiCaprio', 'Joseph Gordon-Levitt', 'Ellen Page'],
      duration: const Duration(hours: 2, minutes: 28),
      ageRating: 'PG-13',
      isTrending: true,
    ),
    Movie(
      id: '3',
      title: 'RRR',
      description:
          'Set in the 1920s, two legendary revolutionaries, Alluri Sitarama Raju and Komaram Bheem, fight against British colonialists and the Nizam of Hyderabad, forging a friendship that changes the course of history.',
      imageUrl: 'assets/images/RRR.jpg', // Web URL for poster
      backdropUrl: 'assets/images/RRR.jpg', // Web URL for backdrop
      genres: ['Action', 'Drama', 'Historical'],
      rating: 8.5,
      year: 2022,
      director: 'S. S. Rajamouli',
      cast: ['N. T. Rama Rao Jr.', 'Ram Charan', 'Alia Bhatt', 'Ajay Devgn'],
      duration: const Duration(hours: 3, minutes: 0),
      ageRating: 'PG-13',
      isTrending: true,
    ),
    Movie(
      id: '4',
      title: 'The Matrix',
      description:
          'A computer hacker learns from mysterious rebels about the true nature of his reality and his role in the war against its controllers.',
      imageUrl: 'assets/images/matrix.png',
      backdropUrl: 'assets/images/matrix.jpg',
      genres: ['Action', 'Sci-Fi'],
      rating: 8.7,
      year: 1999,
      director: 'The Wachowskis',
      cast: ['Keanu Reeves', 'Laurence Fishburne', 'Carrie-Anne Moss'],
      duration: const Duration(hours: 2, minutes: 16),
      ageRating: 'R',
    ),
    Movie(
      id: '5',
      title: 'OG',
      description: 'gangster return',
      imageUrl: 'assets/images/OG.jpeg',
      backdropUrl: 'assets/images/OG.jpeg',
      genres: ['Adventure', 'Drama', 'Sci-Fi'],
      rating: 8.6,
      year: 2014,
      director: 'Sujeeth',
      cast: ['Pawan Kalyan', 'PriyankaMohan', 'Prakash Raj'],
      duration: const Duration(hours: 2, minutes: 49),
      ageRating: 'PG-13',
    ),
  ];

  static List<Movie> getSimilarMovies(Movie currentMovie, {int limit = 5}) {
    return movies
        .where((movie) =>
            movie.id != currentMovie.id &&
            movie.genres.any((genre) => currentMovie.genres.contains(genre)))
        .take(limit)
        .toList();
  }

  static List<Movie> getTrendingMovies() {
    return movies.where((movie) => movie.isTrending).toList();
  }

  static List<Movie> filterMovies({
    String? query,
    List<String>? genres,
    double? minRating,
    int? minYear,
    int? maxYear,
  }) {
    var filteredMovies = movies;

    if (query != null && query.isNotEmpty) {
      filteredMovies = filteredMovies
          .where((movie) =>
              movie.title.toLowerCase().contains(query.toLowerCase()) ||
              movie.director.toLowerCase().contains(query.toLowerCase()) ||
              movie.cast.any(
                  (actor) => actor.toLowerCase().contains(query.toLowerCase())))
          .toList();
    }

    if (genres != null && genres.isNotEmpty) {
      filteredMovies = filteredMovies
          .where((movie) => movie.genres.any((genre) => genres.contains(genre)))
          .toList();
    }

    if (minRating != null) {
      filteredMovies =
          filteredMovies.where((movie) => movie.rating >= minRating).toList();
    }

    if (minYear != null) {
      filteredMovies =
          filteredMovies.where((movie) => movie.year >= minYear).toList();
    }

    if (maxYear != null) {
      filteredMovies =
          filteredMovies.where((movie) => movie.year <= maxYear).toList();
    }

    return filteredMovies;
  }

  static List<Movie> sortMovies(List<Movie> movies, String sortBy) {
    switch (sortBy) {
      case 'rating_desc':
        movies.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'rating_asc':
        movies.sort((a, b) => a.rating.compareTo(b.rating));
        break;
      case 'year_desc':
        movies.sort((a, b) => b.year.compareTo(a.year));
        break;
      case 'year_asc':
        movies.sort((a, b) => a.year.compareTo(b.year));
        break;
      case 'title_asc':
        movies.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'title_desc':
        movies.sort((a, b) => b.title.compareTo(a.title));
        break;
    }
    return movies;
  }
}
