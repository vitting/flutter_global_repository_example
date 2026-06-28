import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_global_repository_example/bloc/data_update_bloc/data_update_state.dart';
import 'package:flutter_global_repository_example/data_repository.dart';
import 'package:flutter_global_repository_example/item_model.dart';

part 'data_update_event.dart';

class DataUpdateBloc extends Bloc<DataUpdateEvent, DataUpdateState> {
  final DataRepository _repository;
  StreamSubscription? _streamSubscription;

  DataUpdateBloc(this._repository) : super(DataUpdateInitial()) {
    on<FetchDataUpdateEvent>((event, emit) {
      List<ItemModel> items = [
        ItemModel(id: '1', name: 'Item 1'),
        ItemModel(id: '2', name: 'Item 2'),
        ItemModel(id: '3', name: 'Item 3'),
      ];

      emit(DataUpdateSuccess(items));
    });
    on<RepositoryDataUpdateEvent>((event, emit) {
      if (state is DataUpdateSuccess) {
        final currentState = state as DataUpdateSuccess;
        final updatedData = currentState.data.map((item) {
          if (item.id == event.idToUpdate) {
            return ItemModel(id: item.id, name: 'Updated ${item.name}');
          }
          return item;
        }).toList();
        debugPrint('***********DataUpdateBloc: Updating data for item ${event.idToUpdate}');
        emit(DataUpdateSuccess(updatedData));
      }
    });

    _streamSubscription = _repository.dataStream.listen((nyData) {
      debugPrint('***********DataUpdateBloc: Received new data from repository: $nyData');
      add(RepositoryDataUpdateEvent(nyData));
    });
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
