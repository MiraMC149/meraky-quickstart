import 'package:flutter/material.dart';
import 'package:meraky_session/app_routes.dart';

/// Type a name, then send it to the next screen in two different ways.
class PassingDataView extends StatefulWidget {
  const PassingDataView({super.key});

  @override
  State<PassingDataView> createState() => _PassingDataViewState();
}

class _PassingDataViewState extends State<PassingDataView> {
  final _controller = TextEditingController(text: 'Mira');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Passing Data')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Name to send',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),

          // WAY 1 — constructor: the data is a normal widget parameter.
          // Forget it or send the wrong type and the code does not compile.
          FilledButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.home);
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) =>
              //         ConstructorDetailView(name: _controller.text),

              //   ),
              // );
            },
            child: const Text('Send via constructor'),
          ),
          const SizedBox(height: 16),

          // WAY 2 — route arguments: the data travels next to the route name.
          // `arguments` accepts any Object, so the compiler cannot check it.
          FilledButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.argumentsDetail,
                arguments: _controller.text,
              );
            },
            child: const Text('Send via route arguments'),
          ),
        ],
      ),
    );
  }
}

/// WAY 1 — receives the name through its constructor.
class ConstructorDetailView extends StatelessWidget {
  const ConstructorDetailView({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Via Constructor')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Hello, $name!', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 24),

            // pop removes this screen and shows the one underneath.
            // Same result as tapping the back arrow.
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Go back (pop)'),
            ),
          ],
        ),
      ),
    );
  }
}

/// WAY 2 — has no parameter; it reads the name from the route itself.
class ArgumentsDetailView extends StatelessWidget {
  const ArgumentsDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    // `arguments` is an Object?, so we must cast it. If the sender forgot it
    // or sent another type, this line crashes when the screen opens.
    final name = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: const Text('Via Route Arguments')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Hello, $name!', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 24),

            // Opens home and removes the old screens under it.
            // The function is asked about each old screen: "stop here?"
            // Always false = never stop = remove them all, so home has no
            // back arrow. Real use: after login or logout.
            FilledButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.home,
                  (route) => false,
                );
              },
              child: const Text('Home (pushNamedAndRemoveUntil)'),
            ),
          ],
        ),
      ),
    );
  }
}
