import 'package:equatable/equatable.dart';

class ItemModel extends Equatable {
  final String id;
  final String name;

  const ItemModel({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];

  @override
  bool get stringify => true;
}
