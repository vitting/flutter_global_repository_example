import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_global_repository_example/bloc/data_update_bloc/data_update_bloc.dart';
import 'package:flutter_global_repository_example/data_repository.dart';
import 'package:flutter_global_repository_example/injection.dart';
import 'package:flutter_global_repository_example/item_model.dart';
import 'package:flutter_global_repository_example/router/app_router.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  List<ItemModel> items = [
    ItemModel(id: '1', name: 'Item 1'),
    ItemModel(id: '2', name: 'Item 2'),
    ItemModel(id: '3', name: 'Item 3'),
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DataUpdateBloc(getIt<DataRepository>())..add(FetchDataUpdateEvent()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('List Page'),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(item.name),
                  onTap: () {
                    DetailRoute(id: item.id).goRelative(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
