import 'package:rentrack/models/detail_rental_model.dart';
import 'package:rentrack/providers/interface/interface_provider.dart';
import 'package:rentrack/services/api_service.dart';

class DetailRentalProvider extends InterfaceProvider {
  @override
  Future<dynamic> fetchItems() async {
    try {
      final value = await ApiService(token: userToken!).fetchVehicleRent();
      // return value;
      return value
          .map<DetailRentalModel>((item) => DetailRentalModel.fromJson(item))
          .toList();
    } catch (error) {
      errorMessage = error.toString();
      return [errorMessage];
    }
  }
}
