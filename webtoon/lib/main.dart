// Webtoon API: https://webtoon-crawler.nomadcoders.workers.dev/

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:webtoon/screens/home_screen.dart';
import 'package:webtoon/services/api_service.dart';

void main() {
  print('Hi');
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
    //return CupertinoApp(home: HomeScreen());
  }
}
