import 'package:flutter/material.dart';
import 'package:flexicon_flutter/flexicon_flutter.dart';

void main() {
  runApp(const LibertyIconsAPIExampleApp());
}

class LibertyIconsAPIExampleApp extends StatelessWidget {
  const LibertyIconsAPIExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liberty Icons API Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const APIIntegrationScreen(),
    );
  }
}

class APIIntegrationScreen extends StatefulWidget {
  const APIIntegrationScreen({super.key});

  @override
  State<APIIntegrationScreen> createState() => _APIIntegrationScreenState();
}

class _APIIntegrationScreenState extends State<APIIntegrationScreen> {
  int _selectedIndex = 0;

  // Simulated API response data
  final List<Map<String, dynamic>> categories = [
    {
      "id": 1,
      "name": "Civil Law",
      "slug": "civil-law",
      "description": "Property disputes, Rental agreements, etc.",
      "icon": "legal-document-01",
      "sort_order": 1
    },
    {
      "id": 2,
      "name": "Criminal Law",
      "slug": "criminal-law",
      "description": "Criminal cases, Legal proceedings, etc.",
      "icon": "legal-document-02",
      "sort_order": 2
    },
    {
      "id": 3,
      "name": "Family Law",
      "slug": "family-law",
      "description": "Divorce, Child custody, etc.",
      "icon": "legal-document-03",
      "sort_order": 3
    },
    {
      "id": 4,
      "name": "Corporate Law",
      "slug": "corporate-law",
      "description": "Business law, Contracts, etc.",
      "icon": "legal-document-04",
      "sort_order": 4
    },
    {
      "id": 5,
      "name": "Real Estate Law",
      "slug": "real-estate-law",
      "description": "Property law, Land disputes, etc.",
      "icon": "legal-document-05",
      "sort_order": 5
    },
    {
      "id": 6,
      "name": "Immigration Law",
      "slug": "immigration-law",
      "description": "Visa, Citizenship, etc.",
      "icon": "legal-document-06",
      "sort_order": 6
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liberty Icons API Integration'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Row(
        children: [
          // Sidebar with categories
          Container(
            width: 250,
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Theme.of(context).dividerColor,
                ),
              ),
            ),
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = _selectedIndex == index;

                return ListTile(
                  leading: LibertyIconsAPI.getCategoryIconWithFallback(
                    category['icon'] as String?,
                    size: 24,
                    color: isSelected
                        ? Theme.of(context).primaryColor
                        : Colors.grey[600],
                  ),
                  title: Text(
                    category['name'] as String,
                    style: TextStyle(
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  subtitle: Text(
                    category['description'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  selected: isSelected,
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                );
              },
            ),
          ),
          // Main content area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'API Integration Examples',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 16),

                  // Selected category details
                  if (categories.isNotEmpty) ...[
                    _buildCategoryDetails(categories[_selectedIndex]),
                    const SizedBox(height: 24),
                  ],

                  // Code examples
                  _buildCodeExamples(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryDetails(Map<String, dynamic> category) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                LibertyIconsAPI.getCategoryIconWithFallback(
                  category['icon'] as String?,
                  size: 32,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category['name'] as String,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        category['description'] as String,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildInfoChip('ID', category['id'].toString()),
                const SizedBox(width: 8),
                _buildInfoChip('Slug', category['slug'] as String),
                const SizedBox(width: 8),
                _buildInfoChip('Sort Order', category['sort_order'].toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String label, String value) {
    return Chip(
      label: Text('$label: $value'),
      backgroundColor: Colors.grey[100],
    );
  }

  Widget _buildCodeExamples() {
    final selectedCategory = categories[_selectedIndex];
    final iconName = selectedCategory['icon'] as String;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Code Examples',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),

        // Basic usage
        _buildCodeBlock(
          'Basic Usage',
          '''
// Get icon widget from API response
final iconWidget = LibertyIconsAPI.getCategoryIcon(
  '${iconName}',
  size: 24,
  color: Colors.blue,
);

// Use in your UI
IconButton(
  icon: iconWidget ?? Icon(Icons.help_outline),
  onPressed: () {},
)
          ''',
        ),

        const SizedBox(height: 16),

        // With fallback
        _buildCodeBlock(
          'With Fallback',
          '''
// Always returns a valid icon (with fallback)
final iconWidget = LibertyIconsAPI.getCategoryIconWithFallback(
  '${iconName}',
  size: 24,
  color: Colors.blue,
);

// Safe to use without null check
IconButton(
  icon: iconWidget,
  onPressed: () {},
)
          ''',
        ),

        const SizedBox(height: 16),

        // Validation
        _buildCodeBlock(
          'Icon Validation',
          '''
// Check if icon exists before using
if (LibertyIconsAPI.isValidIcon('${iconName}')) {
  final iconWidget = LibertyIconsAPI.getCategoryIcon('${iconName}');
  // Use the icon
} else {
  // Handle missing icon
  print('Icon not found: ${iconName}');
}
          ''',
        ),

        const SizedBox(height: 16),

        // List usage
        _buildCodeBlock(
          'List Usage',
          '''
// Build a list of categories with icons
ListView.builder(
  itemCount: categories.length,
  itemBuilder: (context, index) {
    final category = categories[index];
    return ListTile(
      leading: LibertyIconsAPI.getCategoryIconWithFallback(
        category['icon'] as String?,
        size: 24,
        color: Theme.of(context).primaryColor,
      ),
      title: Text(category['name']),
      subtitle: Text(category['description']),
    );
  },
)
          ''',
        ),
      ],
    );
  }

  Widget _buildCodeBlock(String title, String code) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Text(
                code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
