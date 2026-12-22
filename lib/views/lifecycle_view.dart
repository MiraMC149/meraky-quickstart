import 'package:flutter/material.dart';

class LifecycleView extends StatefulWidget {
  const LifecycleView({super.key});

  @override
  State<LifecycleView> createState() => _LifecycleViewState();
}

class _LifecycleViewState extends State<LifecycleView> {
  int _parentTaps = 0;
  final List<String> _events = [];

  void _recordEvent(String event) {
    setState(() {
      _events.insert(0, event);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Lifecycle'),
      ),
      body: Column(
        children: [
          LifecycleChild(
            taps: _parentTaps,
            onEvent: _recordEvent,
          ),
          ElevatedButton(
            onPressed: () => setState(() => _parentTaps++),
            child: const Text('Trigger Parent Rebuild'),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Lifecycle Events',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _events.length,
              itemBuilder: (context, index) => ListTile(
                dense: true,
                title: Text(_events[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LifecycleChild extends StatefulWidget {
  const LifecycleChild({
    super.key,
    required this.taps,
    required this.onEvent,
  });

  final int taps;
  final ValueChanged<String> onEvent;

  @override
  State<LifecycleChild> createState() => _LifecycleChildState();
}

class _LifecycleChildState extends State<LifecycleChild> {
  final _controller = TextEditingController(); // created once
  bool _notify = true;
  int _likes = 0;

  @override
  void initState() {
    super
        .initState(); // 1) once, before the first build: start timers, streams, controllers
    widget.onEvent('initState');
  }

  @override
  void didChangeDependencies() {
    super
        .didChangeDependencies(); // 2) after initState and when an InheritedWidget (Theme, Provider) changes
    widget.onEvent('didChangeDependencies');
  }

  @override
  void didUpdateWidget(covariant LifecycleChild oldWidget) {
    super.didUpdateWidget(
      oldWidget,
    ); // 3) runs on EVERY parent rebuild; compare old vs new
    if (oldWidget.taps != widget.taps) {
      widget.onEvent(
        'didUpdateWidget: taps ${oldWidget.taps} → ${widget.taps}',
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // 5) clean up: controllers, subscriptions, timers
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 4) build runs MANY times — keep it fast, no side effects here
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Coin to watch',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) =>
                setState(() {}), // rebuild to show the live text below
          ),
          Text('You typed: ${_controller.text}'),
          SwitchListTile(
            title: const Text('Price alerts'),
            value: _notify,
            onChanged: (v) => setState(() => _notify = v),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.thumb_up),
                onPressed: () => setState(() => _likes++),
              ),
              Text('Likes: $_likes · parent taps: ${widget.taps}'),
            ],
          ),
        ],
      ),
    );
  }
}
