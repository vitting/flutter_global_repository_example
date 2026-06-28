import 'dart:async';

class DataRepository {
  // En broadcast controller lader flere instanser lytte samtidig.
  // Tip: Hvis du bruger pakken 'rxdart', kan du bruge BehaviorSubject<String>,
  // så den nye Bloc altid får den seneste værdi med det samme, når den starter.
  final StreamController<String> _dataStreamController = StreamController<String>.broadcast();

  // Eksponer streamen, så din Bloc kan lytte til den
  Stream<String> get dataStream => _dataStreamController.stream;

  // Funktionen som Side 2 kalder for at opdatere data
  void updateData(String newData) {
    _dataStreamController.add(newData);
  }

  // Husk at rydde op, hvis appen lukker ned
  void dispose() {
    _dataStreamController.close();
  }
}
