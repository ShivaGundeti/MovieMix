import 'package:flutter/material.dart';

class FilterBottomSheet extends StatefulWidget {
  final List<String> selectedGenres;
  final double minRating;
  final int minYear;
  final String sortBy;
  final Function(List<String>, double, int, String) onApplyFilters;

  const FilterBottomSheet({
    super.key,
    required this.selectedGenres,
    required this.minRating,
    required this.minYear,
    required this.sortBy,
    required this.onApplyFilters,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late List<String> _selectedGenres;
  late double _minRating;
  late int _minYear;
  late String _sortBy;

  final List<String> _allGenres = [
    'Action',
    'Adventure',
    'Comedy',
    'Crime',
    'Drama',
    'Fantasy',
    'Horror',
    'Mystery',
    'Romance',
    'Sci-Fi',
    'Thriller',
  ];

  final Map<String, String> _sortOptions = {
    'rating_desc': 'Rating (High to Low)',
    'rating_asc': 'Rating (Low to High)',
    'year_desc': 'Year (Newest First)',
    'year_asc': 'Year (Oldest First)',
    'title_asc': 'Title (A-Z)',
    'title_desc': 'Title (Z-A)',
  };

  @override
  void initState() {
    super.initState();
    _selectedGenres = List.from(widget.selectedGenres);
    _minRating = widget.minRating;
    _minYear = widget.minYear;
    _sortBy = widget.sortBy;
  }

  void _toggleGenre(String genre) {
    setState(() {
      if (_selectedGenres.contains(genre)) {
        _selectedGenres.remove(genre);
      } else {
        _selectedGenres.add(genre);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter & Sort',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Genres',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _allGenres.map((genre) => FilterChip(
                      selected: _selectedGenres.contains(genre),
                      label: Text(genre),
                      onSelected: (selected) => _toggleGenre(genre),
                      selectedColor: const Color(0xFF8B0000),
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _selectedGenres.contains(genre)
                            ? Colors.white
                            : Colors.white70,
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Minimum Rating',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Slider(
                          value: _minRating,
                          min: 0,
                          max: 10,
                          divisions: 20,
                          label: _minRating.toStringAsFixed(1),
                          onChanged: (value) {
                            setState(() {
                              _minRating = value;
                            });
                          },
                          activeColor: const Color(0xFF8B0000),
                          inactiveColor: Colors.grey[800],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF8B0000),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _minRating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Release Year',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded,
                          color: Colors.white54),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Slider(
                          value: _minYear.toDouble(),
                          min: 1970,
                          max: 2024,
                          divisions: 54,
                          label: _minYear.toString(),
                          onChanged: (value) {
                            setState(() {
                              _minYear = value.toInt();
                            });
                          },
                          activeColor: const Color(0xFF8B0000),
                          inactiveColor: Colors.grey[800],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF8B0000),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _minYear.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Sort By',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _sortOptions.entries.map((entry) => FilterChip(
                      selected: _sortBy == entry.key,
                      label: Text(entry.value),
                      onSelected: (selected) {
                        setState(() {
                          _sortBy = entry.key;
                        });
                      },
                      selectedColor: const Color(0xFF8B0000),
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color: _sortBy == entry.key
                            ? Colors.white
                            : Colors.white70,
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _selectedGenres.clear();
                        _minRating = 0;
                        _minYear = 1970;
                        _sortBy = 'rating_desc';
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF8B0000)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Reset All'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApplyFilters(
                        _selectedGenres,
                        _minRating,
                        _minYear,
                        _sortBy,
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B0000),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Apply Filters'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}