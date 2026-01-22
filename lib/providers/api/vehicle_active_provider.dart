import 'package:rentrack/providers/interface/interface_provider.dart';
import 'package:rentrack/services/api_service.dart';

class VehicleActiveProvider extends InterfaceProvider {
  @override
  Future<dynamic> fetchItems() async {
    try {
      final result = await ApiService(
        token: super.userToken!,
      ).fetchVehicleActive();
      return result;
    } catch (e) {
      // handle error
      return [];
    }
  }
}
