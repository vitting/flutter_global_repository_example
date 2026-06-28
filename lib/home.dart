import 'package:flutter/material.dart';
import 'package:flutter_global_repository_example/web_scaffold.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return WebScaffold(
      content: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Content')]),
    );
  }
}
