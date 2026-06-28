import 'package:flutter/material.dart';
import 'package:flutter_global_repository_example/menu.dart';
import 'package:flutter_global_repository_example/topbar.dart';

class WebScaffold extends StatelessWidget {
  final Widget content;
  const WebScaffold({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Topbar(),
          Expanded(
            child: Row(
              children: [
                Menu(),
                Expanded(
                  child: Column(children: [Expanded(child: content)]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
