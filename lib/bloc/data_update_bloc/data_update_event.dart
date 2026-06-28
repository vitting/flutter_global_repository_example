part of 'data_update_bloc.dart';

sealed class DataUpdateEvent extends Equatable {
  const DataUpdateEvent();

  @override
  List<Object> get props => [];
}

class FetchDataUpdateEvent extends DataUpdateEvent {
  const FetchDataUpdateEvent();
}

class RepositoryDataUpdateEvent extends DataUpdateEvent {
  final String idToUpdate;
  const RepositoryDataUpdateEvent(this.idToUpdate);

  @override
  List<Object> get props => [idToUpdate];
}
