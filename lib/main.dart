import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'package:meraky_session/app_routes.dart';
import 'package:meraky_session/controller/app_controllers.dart';
import 'package:meraky_session/views/counter2_view.dart';
import 'package:meraky_session/views/counter_view.dart';
import 'package:meraky_session/views/crypto_list_view.dart';
import 'package:meraky_session/views/home_view.dart';
import 'package:meraky_session/views/lifecycle_view.dart';
import 'package:meraky_session/views/listview_comparison_view.dart';
import 'package:meraky_session/views/passing_data_view.dart';
import 'package:meraky_session/views/red_to_yellow_view.dart';
import 'package:meraky_session/views/riverpod_counter_view.dart';
import 'package:meraky_session/views/riverpod_crypto_view.dart';
import 'package:meraky_session/views/routing_home_view.dart';
import 'package:meraky_session/views/watch_read_select_view.dart';

void main() {
  // Makes the Riverpod providers in appContainer available to every widget.
  runApp(
    UncontrolledProviderScope(container: appContainer, child: const MyApp()),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // ===========================================================================
  // STEP 1 — TOGGLE LANGUAGE
  // The app owns the current locale. Changing it rebuilds MaterialApp, which
  // swaps the strings AND flips the text direction (LTR <-> RTL) for us.
  // ===========================================================================
  Locale _locale = const Locale('en');

  void _setArabic(bool isArabic) {
    setState(() => _locale = Locale(isArabic ? 'ar' : 'en'));
  }

  @override
  Widget build(BuildContext context) {
    bool isLoggedIn = false;
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      locale: _locale,
      // supportedLocales: AppLocalizations.supportedLocales,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home: const HomeView(),
      //  home: const CounterView(),pain
      // home: const Counter2View(),
      // home: const RedToYellowView(),
      // home: const RoutingHomeView(),
      // home: const RiverpodCounterView(),
      home: const RiverpodCryptoView(),
      // home: const CryptoListView(),

      // Named routes: name -> screen. `home:` above is already the '/' route,
      // so '/' must not be listed here too.
      // routes: {
      //   AppRoutes.listViewComparison: (context) =>
      //       const ListViewComparisonView(),
      //   AppRoutes.passingData: (context) => const PassingDataView(),
      //   AppRoutes.argumentsDetail: (context) => const ArgumentsDetailView(),
      // },
      initialRoute: '/',
      routes: {
        "/pass": (context) => const PassingDataView(),
        AppRoutes.cryptoList: (context) => const CryptoListView(),
        AppRoutes.cryptoDetail: (context) => const CryptoDetailView(),
        AppRoutes.riverpodCounter: (context) => const RiverpodCounterView(),
        AppRoutes.riverpodCrypto: (context) => const RiverpodCryptoView(),
        AppRoutes.watchReadSelect: (context) => const WatchReadSelectView(),
      },
      onGenerateRoute: (settings) {
        final requiredAuth = ['/patients', '/history'];
        if (requiredAuth.contains(settings.name) && !isLoggedIn) {
          return MaterialPageRoute(builder: ((context) => CounterView()));
        }
      },

      //  LanguageScreen(
      //   isArabic: _locale.languageCode == 'ar',
      //   onLanguageChanged: _setArabic,
      // ),
    );
  }
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({
    super.key,
    required this.isArabic,
    required this.onLanguageChanged,
  });

  final bool isArabic;
  final ValueChanged<bool> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(l10n.appTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.greetUser(isArabic ? 'ميرا' : 'Mira'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),

          // STEP 1 (continued) — the switch that flips the whole app.
          SwitchListTile(
            title: Text(l10n.language),
            subtitle: Text(isArabic ? l10n.arabic : 'English'),
            value: isArabic,
            onChanged: onLanguageChanged,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 48, top: 16, right: 16, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.paddingCardTitle,
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(l10n.paddingCardBody),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: 48,
                top: 16,
                end: 16,
                bottom: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.paddingCardTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(l10n.paddingCardBody),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const DetailsScreen()),
            ),
            // Icons.arrow_forward is marked "matchTextDirection", so it
            // points left automatically in Arabic.
            icon: const Icon(Icons.arrow_forward),
            label: Text(l10n.openDetails),
          ),
        ],
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      // =======================================================================
      // STEP 4 — POINT AT THE MIRRORED BACK BUTTON
      // We never wrote a back button. AppBar adds one, and because the app
      // is in RTL it sits on the RIGHT and the arrow points RIGHT in Arabic.
      // =======================================================================
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(l10n.detailsTitle),

        // Wrong way to build a custom back button: a hard-coded image or a
        // Transform that doesn't know about direction would NOT flip.
        // Right way: use BackButton() or an icon with matchTextDirection.
        // leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Text(
          l10n.detailsBody,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
