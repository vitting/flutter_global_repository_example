import 'package:flutter_global_repository_example/data_repository.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

void setupDependencies() {
  if (!getIt.isRegistered<DataRepository>()) {
    getIt.registerSingleton<DataRepository>(DataRepository());
  }
}
