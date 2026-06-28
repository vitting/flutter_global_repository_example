import 'package:flutter/material.dart';
import 'package:flutter_global_repository_example/router/app_router.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          onTap: () {
            DetailRoute(id: '1').goRelative(context);
          },
          title: const Text('Item 1'),
        ),
        ListTile(
          onTap: () {
            DetailRoute(id: '2').goRelative(context);
          },
          title: const Text('Item 2'),
        ),
        ListTile(
          onTap: () {
            DetailRoute(id: '3').goRelative(context);
          },
          title: const Text('Item 3'),
        ),
      ],
    );
  }
}
