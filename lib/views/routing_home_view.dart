import 'package:flutter/material.dart';
import 'package:meraky_session/app_routes.dart';
import 'package:meraky_session/views/red_to_yellow_view.dart';

/// Routing demo — the start screen. Each button teaches one idea.
/// Think of the Navigator as a stack of screens: push adds one on top,
/// pop removes the top one.
class RoutingHomeView extends StatelessWidget {
  const RoutingHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Routing Demo')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1) Navigator.push + MaterialPageRoute: we build the screen here.
            // The back arrow in the next AppBar is added by Flutter, and it
            // pops the screen for us.
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RedToYellowView(),
                  ),
                );
              },
              child: const Text('Red to Yellow (push)'),
            ),
            const SizedBox(height: 16),

            // 2) Named route: we only give a name. The `routes:` map in
            // main.dart decides which screen that name opens.
            FilledButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.listViewComparison);
              },
              child: const Text('ListView Comparison (pushNamed)'),
            ),
            const SizedBox(height: 16),

            // 3) Opens the screen that shows how to send data to a route.
            FilledButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.passingData);
              },
              child: const Text('Passing Data (constructor vs arguments)'),
            ),
          ],
        ),
      ),
    );
  }
}
