import 'package:flutter/material.dart';

void main() {
  runApp(const CustomScrollDemoApp());
}

class CustomScrollDemoApp extends StatelessWidget {
  const CustomScrollDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: CustomScrollDemo(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CustomScrollDemo extends StatelessWidget {
  const CustomScrollDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // SliverAppBar
          SliverAppBar(
            pinned: true,
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('CustomScrollView Demo'),
              background: Image.network(
                'https://flutter.dev/assets/homepage/carousel/slide_1-bg-ef53b93a2bde97aa5a84c9ad4855ce9ac4956e5ff9370cc1e641e7404b2ad453.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Sliver List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
                return ListTile(
                  leading: const Icon(Icons.star),
                  title: Text('List Item #${index + 1}'),
                );
              },
              childCount: 8,
            ),
          ),

          // Sliver Grid
          SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
                return Container(
                  color: Colors.blue[100 * ((index % 8) + 1)],
                  child: Center(
                    child: Text('Grid #${index + 1}'),
                  ),
                );
              },
              childCount: 8,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
          ),

          // More list at bottom
          SliverFixedExtentList(
            itemExtent: 50,
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
                return ListTile(
                  leading: const Icon(Icons.label),
                  title: Text('Bottom List #${index + 1}'),
                );
              },
              childCount: 6,
            ),
          ),
        ],
      ),
    );
  }
}