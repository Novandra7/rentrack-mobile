import 'package:rentrack/providers/interface/interface_provider.dart';
import 'package:rentrack/services/api_service.dart';

class VehicleRentProvider extends InterfaceProvider {
  @override
  Future<dynamic> fetchItems() async {
    try {
      final result = await ApiService(
        token: super.userToken!,
      ).fetchActiveRentalValue();
      return result;
    } catch (e) {
      // handle error
      return [];
    }
  }
}
