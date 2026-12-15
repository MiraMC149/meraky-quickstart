import 'package:flutter/material.dart';

/// S7 exercise — "List Red to Yellow": tap a red tile, it turns yellow.
/// The screen is Stateful (owns the data); each tile is Stateless (just draws).
class RedToYellowView extends StatefulWidget {
  const RedToYellowView({super.key});

  @override
  State<RedToYellowView> createState() => _RedToYellowViewState();
}

class _RedToYellowViewState extends State<RedToYellowView> {
  final List<bool> _isYellow = List.filled(10, false);

  int get _yellowCount => _isYellow.where((y) => y).length;

  void _toggle(int index) {
    setState(() {
      _isYellow[index] = !_isYellow[index];
    });
  }

  void _reset() {
    setState(() {
      _isYellow.fillRange(0, _isYellow.length, false);
    });
  }

// ListView(
//   children: [
//     Container(), 
//     ListTile(),
//     Row(),
//     Column(), 
//     ColorTile()
//   ]
// )

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Red to Yellow · $_yellowCount / ${_isYellow.length}'),
      ),
      body: ListView.builder(
        itemCount: _isYellow.length,
        itemBuilder: (context, index) => ColorTile(
          label: 'Item ${index + 1}',
          color: _isYellow[index] ? Colors.yellow : Colors.red,
          onTap: () => _toggle(index),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _reset,
        icon: const Icon(Icons.refresh),
        label: const Text('All red'),
      ),
    );
  }
}
/// A single tile: Stateless, it just draws what the parent tells it.
class ColorTile extends StatelessWidget {
  const ColorTile({
    super.key,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              label,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
