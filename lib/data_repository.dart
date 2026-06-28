import 'package:rxdart/rxdart.dart';

class DataRepository {
  final BehaviorSubject<String> _dataStreamController = BehaviorSubject<String>();

  Stream<String> get dataStream => _dataStreamController.stream;

  void updateData(String newData) {
    _dataStreamController.add(newData);
  }

  // Husk at rydde op, hvis appen lukker ned
  void dispose() {
    _dataStreamController.close();
  }
}
