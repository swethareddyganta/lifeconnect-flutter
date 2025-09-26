
import 'package:flutter/material.dart';
import 'package:lifeconnect/services/search_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchService = SearchService();
  final _nameController = TextEditingController();
  final _memoryController = TextEditingController();
  final _locationController = TextEditingController();
  final _yearsController = TextEditingController();
  final _keywordsController = TextEditingController();

  bool _isLoading = false;
  List<Map<String, dynamic>> _searchResults = [];

  void _search() async {
    setState(() {
      _isLoading = true;
    });

    final name = _nameController.text;
    final memory = _memoryController.text;
    final location = _locationController.text;
    final years = int.tryParse(_yearsController.text);
    final keywords = _keywordsController.text.split(',').map((e) => e.trim()).toList();

    final results = await _searchService.searchPeople(
      name: name.isNotEmpty ? name : null,
      memory: memory.isNotEmpty ? memory : null,
      location: location.isNotEmpty ? location : null,
      years: years,
      keywords: keywords.isNotEmpty ? keywords : null,
    );

    setState(() {
      _searchResults = results;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LifeConnect'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Person\'s name',
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _memoryController,
              decoration: const InputDecoration(
                labelText: 'Enter person\'s memory',
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Where you met',
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _yearsController,
              decoration: const InputDecoration(
                labelText: 'When you met (years)',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _keywordsController,
              decoration: const InputDecoration(
                labelText: 'Keywords (optional, comma-separated)',
              ),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _search,
              child: const Text('Search'),
            ),
            const SizedBox(height: 16.0),
            if (_isLoading)
              const CircularProgressIndicator()
            else if (_searchResults.isEmpty)
              const Text('No results found.')
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _searchResults.length,
                  itemBuilder: (context, index) {
                    final result = _searchResults[index];
                    return ListTile(
                      title: Text(result['name'] ?? ''),
                      subtitle: Text(result['memory'] ?? ''),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
