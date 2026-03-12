import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/news_local_datasource.dart';
import 'logic/providers/news_provider.dart';
import 'ui/screens/headlines_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Local Data Source (Hive)
  final localDataSource = NewsLocalDataSource();
  await localDataSource.init();
  
  runApp(
    ProviderScope(
      overrides: [
        newsLocalDataSourceProvider.overrideWith((ref) => localDataSource),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HeadlinesScreen(),
    );
  }
}
