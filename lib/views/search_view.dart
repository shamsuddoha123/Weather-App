import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/weather_provider.dart';

class SearchView extends ConsumerStatefulWidget {
  const SearchView({super.key});

  @override
  ConsumerState<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends ConsumerState<SearchView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchQuery = _searchController.text;
    final suggestionsAsync = ref.watch(searchSuggestionsProvider(searchQuery));
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search city...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
          ),
          style: TextStyle(color: theme.colorScheme.onSurface, fontSize: 18),
          onChanged: (value) {
            setState(() {}); 
          },
        ),
      ),
      body: suggestionsAsync.when(
        data: (suggestions) {
          if (suggestions.isEmpty && searchQuery.length >= 3) {
            return const Center(child: Text('No cities found'));
          }
          
          return ListView.builder(
            itemCount: suggestions.length,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemBuilder: (context, index) {
              final suggestion = suggestions[index];
              final String name = suggestion['name'];
              final String country = suggestion['country'];
              final String state = suggestion['state'] ?? '';
              
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: isDark ? theme.colorScheme.surface : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text(name),
                  subtitle: Text('$state, $country'),
                  onTap: () {
                    ref.read(weatherProvider.notifier).getWeatherByCity(name);
                    Navigator.pop(context);
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
