
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'providers/tugas_provider.dart';
import 'pages/daftar_tugas_page.dart';
import 'pages/tambah_tugas_page.dart';
import 'pages/statistik_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TugasProvider(),
      child: const PlannerApp(),
    ),
  );
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return KerangkaNavigasi(shell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) =>
                  const DaftarTugasPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistik',
              builder: (context, state) =>
                  const StatistikPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/tambah',
      builder: (context, state) =>
          const TambahTugasPage(),
    ),
  ],
);

class PlannerApp extends StatelessWidget {
  const PlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Planner Tugas Kuliah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF365C8D),
        ),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({
    super.key,
    required this.shell,
  });

  final StatefulNavigationShell shell;

  void _pilihTab(int index) {
    shell.goBranch(
      index,
      initialLocation: index == shell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final jumlahAktif = context.select<TugasProvider, int>(
      (provider) => provider.jumlahAktif,
    );

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilihTab,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Daftar Tugas',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: jumlahAktif > 0,
              label: Text('$jumlahAktif'),
              child: const Icon(Icons.bar_chart_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: jumlahAktif > 0,
              label: Text('$jumlahAktif'),
              child: const Icon(Icons.bar_chart),
            ),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}
