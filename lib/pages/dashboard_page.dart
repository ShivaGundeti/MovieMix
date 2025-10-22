import 'package:flutter/material.dart';
import 'package:movies_app/models/movie_model.dart';
import 'package:movies_app/pages/movie_detail_page.dart';
import 'package:movies_app/services/movie_service.dart';
import 'package:movies_app/widgets/filter_bottom_sheet.dart';
import 'package:movies_app/widgets/movie_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _filteredMovies = [];
  String _sortBy = 'rating_desc';
  List<String> _selectedGenres = [];
  double _minRating = 0;
  int _minYear = 1990;

  @override
  void initState() {
    super.initState();
    _filteredMovies = MovieService.movies;
    _applyFilters();
  }

  void _applyFilters() {
    setState(() {
      _filteredMovies = MovieService.filterMovies(
        query: _searchController.text.isEmpty ? null : _searchController.text,
        genres: _selectedGenres.isEmpty ? null : _selectedGenres,
        minRating: _minRating,
        minYear: _minYear,
      );
      _filteredMovies = MovieService.sortMovies(_filteredMovies, _sortBy);
    });
  }
  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        selectedGenres: _selectedGenres,
        minRating: _minRating,
        minYear: _minYear,
        sortBy: _sortBy,
        onApplyFilters: (genres, rating, year, sort) {
          setState(() {
            _selectedGenres = genres;
            _minRating = rating;
            _minYear = year;
            _sortBy = sort;
          });
          _applyFilters();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: Colors.black,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'MOVIEMIX',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: Colors.red[900],
                      fontSize: 20,
                    ),
              ),
              centerTitle: true,
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF8B0000),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) => _applyFilters(),
                          decoration: InputDecoration(
                            hintText: 'Search movies, directors, actors...',
                            prefixIcon:
                                const Icon(Icons.search, color: Colors.white54),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.filter_list,
                                  color: Colors.white54),
                              onPressed: _showFilterSheet,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_selectedGenres.isNotEmpty ||
                      _minRating > 0 ||
                      _minYear > 1990)
                    Row(
                      children: [
                        Wrap(
                          spacing: 8,
                          children: [
                            if (_selectedGenres.isNotEmpty)
                              ..._selectedGenres.map((genre) => Chip(
                                    label: Text(genre),
                                    backgroundColor: const Color(0xFF8B0000),
                                    deleteIconColor: Colors.white,
                                    onDeleted: () {
                                      setState(() {
                                        _selectedGenres.remove(genre);
                                      });
                                      _applyFilters();
                                    },
                                  )),
                            if (_minRating > 0)
                              Chip(
                                label: Text('Rating: $_minRating+'),
                                backgroundColor: const Color(0xFF8B0000),
                                deleteIconColor: Colors.white,
                                onDeleted: () {
                                  setState(() {
                                    _minRating = 0;
                                  });
                                  _applyFilters();
                                },
                              ),
                            if (_minYear > 1990)
                              Chip(
                                label: Text('From: $_minYear'),
                                backgroundColor: const Color(0xFF8B0000),
                                deleteIconColor: Colors.white,
                                onDeleted: () {
                                  setState(() {
                                    _minYear = 1990;
                                  });
                                  _applyFilters();
                                },
                              ),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: _filteredMovies.isEmpty
                ? SliverToBoxAdapter(
                    child: Center(
                      child: Column(
                        children: [
                          const Icon(Icons.movie_filter_rounded,
                              size: 64, color: Colors.white54),
                          const SizedBox(height: 16),
                          Text(
                            'No movies found',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Try adjusting your filters',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  )
                : SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.7,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final movie = _filteredMovies[index];
                        return MovieCard(
                          movie: movie,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MovieDetailPage(movie: movie),
                              ),
                            );
                          },
                        );
                      },
                      childCount: _filteredMovies.length,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
