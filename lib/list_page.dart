import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_global_repository_example/bloc/data_update_bloc/data_update_bloc.dart';
import 'package:flutter_global_repository_example/bloc/data_update_bloc/data_update_state.dart';
import 'package:flutter_global_repository_example/data_repository.dart';
import 'package:flutter_global_repository_example/injection.dart';
import 'package:flutter_global_repository_example/router/app_router.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DataUpdateBloc(getIt<DataRepository>())..add(FetchDataUpdateEvent()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('List Page'),
          BlocBuilder<DataUpdateBloc, DataUpdateState>(
            builder: (context, state) {
              if (state is! DataUpdateSuccess) {
                return const Center(child: CircularProgressIndicator());
              }

              debugPrint('**************ListPage: DataUpdateSuccess state received with data: ${state.data}');

              final items = state.data;
              return Expanded(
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
              );
            },
          ),
        ],
      ),
    );
  }
}
