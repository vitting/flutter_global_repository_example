import 'dart:async';

import 'package:equatable/equatable.dart';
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
      // emit(DataUpdateSuccess(event.itemToUpdate));
    });

    // START MED AT LYTTE: Forbind Bloc'en til din repository-stream med det samme
    _streamSubscription = _repository.dataStream.listen((nyData) {
      // Hver gang streamen ændrer sig, sender vi et internt event
      // add(RepositoryDataUpdateEvent(nyData));
    });
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
