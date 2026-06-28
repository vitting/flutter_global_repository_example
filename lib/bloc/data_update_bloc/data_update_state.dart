import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_global_repository_example/item_model.dart';

part 'data_update_state.g.dart';

sealed class DataUpdateState extends Equatable {
  const DataUpdateState();

  @override
  List<Object> get props => [];
}

final class DataUpdateInitial extends DataUpdateState {}

@CopyWith()
final class DataUpdateSuccess extends DataUpdateState {
  final List<ItemModel> data;
  const DataUpdateSuccess(this.data);

  @override
  List<Object> get props => [data];
}
