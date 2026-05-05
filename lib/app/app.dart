import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/presentation/router/app_router.dart';
import 'package:calc_bro/theme/app_theme.dart';

class App extends StatelessWidget {
  final CgpaRepository repository;

  const App({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CgpaProvider(repository: repository),
      child: MaterialApp.router(
        title: 'CGPA Tracker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: appRouter,
      ),
    );
  }
}
