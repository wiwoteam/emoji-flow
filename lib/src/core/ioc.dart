import 'package:get_it/get_it.dart';
import 'package:mid_journal/src/presentation/pages/home/home_cubit.dart';
import 'package:mid_journal/src/services/local/pref_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final container = GetIt.instance;
class Ioc {
  static Future<void> setup() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    container.registerSingleton(PrefRepository(sharedPreferences));

    // Cubits
    container.registerSingleton(HomeCubit(prefRepository: container.get()));
  }
}