import 'package:aibuzz_assignment/core/common/cubit/auth_cubit.dart';
import 'package:aibuzz_assignment/core/common/main_screen.dart';
import 'package:aibuzz_assignment/core/services/database_helper.dart';
import 'package:aibuzz_assignment/features/auth/presentation/screens/login_screen.dart';
import 'package:aibuzz_assignment/features/bookmark/bloc/bookmark_bloc.dart';
import 'package:aibuzz_assignment/features/bookmark/presentation/screens/bookmark_screen.dart';
import 'package:aibuzz_assignment/features/home/bloc/home_bloc.dart';
import 'package:aibuzz_assignment/features/home/data/repository/news_repository.dart';
import 'package:aibuzz_assignment/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  debugPrint('=== APP INITIALIZATION LOGS ===');
  debugPrint('Initializing Flutter binding...');
  WidgetsFlutterBinding.ensureInitialized();

  // final database = openDatabase(
  //   join(await getDatabasesPath(), 'doggie_database.db'),

  //   onCreate: (db, version) {
  //     return db.execute(
  //       'CREATE TABLE IF NOT EXISTS news (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT, image TEXT, link TEXT)',
  //     );
  //   },
  // );

  await DatabaseHelper().database;
  debugPrint('Loading environment variables and storage...');
  await Future.wait([GetStorage.init(), dotenv.load(fileName: ".env")]);

  debugPrint('✅ Initialization complete, starting app...');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(
          create: (context) => HomeBloc(newsRepository: NewsRepository()),
        ),
        BlocProvider(create: (context) => BookmarkBloc()),
      ],
      child: MaterialApp(
        title: 'Aibuzz Assignment',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MainScreen(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/home': (context) => const HomeScreen(),
          '/bookmarks': (context) => const BookmarkScreen(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
