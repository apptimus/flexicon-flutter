import 'package:flutter/material.dart';
import 'package:flexicon_flutter/flexicon_flutter.dart';
import 'api_example.dart';

void main() {
  runApp(const LibertyIconsExampleApp());
}

class LibertyIconsExampleApp extends StatelessWidget {
  const LibertyIconsExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liberty Icons Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const IconShowcaseScreen(),
    );
  }
}

class IconShowcaseScreen extends StatefulWidget {
  const IconShowcaseScreen({super.key});

  @override
  State<IconShowcaseScreen> createState() => _IconShowcaseScreenState();
}

class _IconShowcaseScreenState extends State<IconShowcaseScreen> {
  int _selectedIndex = 0;
  Color _iconColor = Colors.blue;
  double _iconSize = 24.0;

  final List<IconCategory> _categories = [
    IconCategory(
      name: 'Alerts & Feedback',
      icons: [
        IconInfo('Alert Circle', AlertsFeedbackIcons.alertCircle),
        IconInfo('Alert Triangle', AlertsFeedbackIcons.alertTriangle),
        IconInfo('Bell', AlertsFeedbackIcons.bell01),
        IconInfo('Notification', AlertsFeedbackIcons.notificationBox),
        IconInfo('Thumbs Up', AlertsFeedbackIcons.thumbsUp),
        IconInfo('Thumbs Down', AlertsFeedbackIcons.thumbsDown),
      ],
    ),
    IconCategory(
      name: 'Arrows',
      icons: [
        IconInfo('Arrow Up', ArrowsIcons.arrowUp),
        IconInfo('Arrow Down', ArrowsIcons.arrowDown),
        IconInfo('Arrow Left', ArrowsIcons.arrowLeft),
        IconInfo('Arrow Right', ArrowsIcons.arrowRight),
        IconInfo('Chevron Up', ArrowsIcons.chevronUp),
        IconInfo('Chevron Down', ArrowsIcons.chevronDown),
        IconInfo('Chevron Left', ArrowsIcons.chevronLeft),
        IconInfo('Chevron Right', ArrowsIcons.chevronRight),
      ],
    ),
    IconCategory(
      name: 'General',
      icons: [
        IconInfo('Home', GeneralIcons.home01),
        IconInfo('Settings', GeneralIcons.settings01),
        IconInfo('Search', GeneralIcons.searchLg),
        IconInfo('Heart', GeneralIcons.heart),
        IconInfo('Bookmark', GeneralIcons.bookmark),
        IconInfo('Activity', GeneralIcons.activity),
      ],
    ),
    IconCategory(
      name: 'Users',
      icons: [
        IconInfo('User 01', UsersIcons.user01),
        IconInfo('User 02', UsersIcons.user02),
        IconInfo('User Circle', UsersIcons.userCircle),
        IconInfo('User Square', UsersIcons.userSquare),
      ],
    ),
    IconCategory(
      name: 'Shapes',
      icons: [
        IconInfo('Star 01', ShapesIcons.star01),
        IconInfo('Star 02', ShapesIcons.star02),
        IconInfo('Circle', ShapesIcons.circle),
        IconInfo('Square', ShapesIcons.square),
      ],
    ),
    IconCategory(
      name: 'Communication',
      icons: [
        IconInfo('Mail', CommunicationIcons.mail01),
        IconInfo('Phone', CommunicationIcons.phone),
        IconInfo('Message', CommunicationIcons.messageSquare01),
        IconInfo('Chat', CommunicationIcons.messageChatCircle),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liberty Icons Showcase'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.api),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const APIIntegrationScreen(),
                ),
              );
            },
            tooltip: 'API Integration Example',
          ),
          IconButton(
            icon: const Icon(Icons.palette),
            onPressed: _showColorPicker,
          ),
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: _showSizeSlider,
          ),
        ],
      ),
      body: Row(
        children: [
          // Sidebar with categories
          Container(
            width: 200,
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Theme.of(context).dividerColor,
                ),
              ),
            ),
            child: ListView.builder(
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_categories[index].name),
                  selected: _selectedIndex == index,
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
                    _categories[_selectedIndex].name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1,
                      ),
                      itemCount: _categories[_selectedIndex].icons.length,
                      itemBuilder: (context, index) {
                        final iconInfo =
                            _categories[_selectedIndex].icons[index];
                        return Card(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              LibertyIcons.svg(
                                iconInfo.path,
                                size: _iconSize,
                                color: _iconColor,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                iconInfo.name,
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showColorPicker() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Icon Color'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ColorOption(
              color: Colors.blue,
              name: 'Blue',
              onTap: () => _setColor(Colors.blue),
            ),
            _ColorOption(
              color: Colors.red,
              name: 'Red',
              onTap: () => _setColor(Colors.red),
            ),
            _ColorOption(
              color: Colors.green,
              name: 'Green',
              onTap: () => _setColor(Colors.green),
            ),
            _ColorOption(
              color: Colors.orange,
              name: 'Orange',
              onTap: () => _setColor(Colors.orange),
            ),
            _ColorOption(
              color: Colors.purple,
              name: 'Purple',
              onTap: () => _setColor(Colors.purple),
            ),
            _ColorOption(
              color: Colors.black,
              name: 'Black',
              onTap: () => _setColor(Colors.black),
            ),
          ],
        ),
      ),
    );
  }

  void _showSizeSlider() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Icon Size'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Size: ${_iconSize.round()}px'),
            Slider(
              value: _iconSize,
              min: 16,
              max: 64,
              divisions: 12,
              onChanged: (value) {
                setState(() {
                  _iconSize = value;
                });
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _setColor(Color color) {
    setState(() {
      _iconColor = color;
    });
    Navigator.of(context).pop();
  }
}

class IconCategory {
  final String name;
  final List<IconInfo> icons;

  IconCategory({required this.name, required this.icons});
}

class IconInfo {
  final String name;
  final String path;

  IconInfo(this.name, this.path);
}

class _ColorOption extends StatelessWidget {
  final Color color;
  final String name;
  final VoidCallback onTap;

  const _ColorOption({
    required this.color,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey),
        ),
      ),
      title: Text(name),
      onTap: onTap,
    );
  }
}
