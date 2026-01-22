import 'package:rentrack/models/rental_model.dart';
import 'package:rentrack/providers/interface/interface_provider.dart';
import 'package:rentrack/services/api_service.dart';

class RentalProvider extends InterfaceProvider {
  @override
  Future<dynamic> fetchItems() async {
    try {
      final value = await ApiService(
        token: userToken!,
      ).fetchEndContractThisYear();
      return value
          .map<RentalModel>((item) => RentalModel.fromJson(item))
          .toList();
    } catch (error) {
      errorMessage = error.toString();
      return [];
    }
  }
}
