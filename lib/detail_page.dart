import 'package:flutter/material.dart';
import 'package:flutter_global_repository_example/data_repository.dart';
import 'package:flutter_global_repository_example/injection.dart';

class DetailPage extends StatelessWidget {
  final String id;
  const DetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellow,
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              final repository = getIt<DataRepository>();
              repository.updateData(id);
            },
            child: const Text('Change value'),
          ),
          Center(child: Text('Detail Page for item $id')),
        ],
      ),
    );
  }
}
