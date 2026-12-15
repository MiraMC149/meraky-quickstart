import 'package:flutter/material.dart';

class ListViewComparisonView extends StatelessWidget {
  const ListViewComparisonView({super.key});

  static const List<String> _fixedItems = [
    'Fixed Item 1',
    'Fixed Item 2',
    'Fixed Item 3',
  ];

  static final List<String> _dynamicItems = List.generate(
    50,
    (index) => 'Dynamic Item #${index + 1}',
  );

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ListView vs ListView.builder'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'ListView'),
              Tab(text: 'ListView.builder'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // 1. Standard ListView: builds all children upfront.
            // Best for small, static, or mixed widget lists.
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Standard ListView (all children built at once)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                for (final item in _fixedItems)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.list),
                      title: Text(item),
                      subtitle: const Text('Eagerly constructed'),
                    ),
                  ),
              ],
            ),

            // 2. ListView.builder: builds visible items lazily on demand.
            // Best for large, dynamic, or API-driven lists.
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _dynamicItems.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(_dynamicItems[index]),
                    subtitle: const Text('Built lazily as you scroll'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
