import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:news_c15_friday/models/NewsResponse.dart';
import 'package:news_c15_friday/models/source_model.dart';
import 'package:news_c15_friday/observer.dart';
import 'package:news_c15_friday/screens/home.dart';
import 'package:path_provider/path_provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  final appDocDir = await getApplicationDocumentsDirectory();

  await Hive.initFlutter();
  // Hive.registerAdapter(SourcesAdapter());

  Hive.registerAdapter(SourcesResponseAdapter());
  Hive.registerAdapter(SourcesAdapter());
  Hive.registerAdapter(NewsResponseAdapter());
  Hive.registerAdapter(ArticlesAdapter());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {HomeScreen.routeName: (c) => HomeScreen()},
      initialRoute: HomeScreen.routeName,
    );
  }
}
