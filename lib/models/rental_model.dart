import 'package:intl/intl.dart';

class RentalModel {
  final String id;
  final String spkNumber;
  final String vehicleId;
  final String locationId;
  final String userWorkUnitId;
  final String startRent;
  final String endRent;
  final String rentPrice;
  final String rentStatus;
  final String note;
  final String createdBy;
  final String? updatedBy;
  final String? deletedBy;
  final String createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final String fuelType;
  final String vehicleType;
  final String vehicleMerk;
  final String vehicleModel;
  final String vendorName;
  final String manufactureYear;
  final String licensePlate;
  final String vehicleCompanyNumber;
  final String location;
  final String locationDetail;
  final String workUnitCode;
  final String workUnitName;

  RentalModel({
    required this.id,
    required this.spkNumber,
    required this.vehicleId,
    required this.locationId,
    required this.userWorkUnitId,
    required this.startRent,
    required this.endRent,
    required this.rentPrice,
    required this.rentStatus,
    required this.note,
    required this.createdBy,
    required this.updatedBy,
    this.deletedBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.fuelType,
    required this.vehicleType,
    required this.vehicleMerk,
    required this.vehicleModel,
    required this.vendorName,
    required this.manufactureYear,
    required this.licensePlate,
    required this.vehicleCompanyNumber,
    required this.location,
    required this.locationDetail,
    required this.workUnitCode,
    required this.workUnitName,
  });

  factory RentalModel.fromJson(Map<String, dynamic> json) {
    return RentalModel(
      id: json['id'],
      spkNumber: json['spk_number'].toString(),
      vehicleId: json['vehicle_id'],
      locationId: json['location_id'],
      userWorkUnitId: json['user_work_unit_id'],
      startRent: json['start_rent'],
      endRent: json['end_rent'],
      rentPrice: json['rent_price'],
      rentStatus: json['rent_status'],
      note: json['note'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      deletedBy: json['deleted_by'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
      fuelType: json['fuel_type'],
      vehicleType: json['vehicle_type'],
      vehicleMerk: json['vehicle_merk'],
      vehicleModel: json['vehicle_model'],
      vendorName: json['vendor_name'],
      manufactureYear: json['manufacture_year'],
      licensePlate: json['license_plate'].toString(),
      vehicleCompanyNumber: json['vehicle_company_number'].toString(),
      location: json['location'],
      locationDetail: json['location_detail'],
      workUnitCode: json['work_unit_code'].toString(),
      workUnitName: json['work_unit_name'],
    );
  }

  String formatNumber(String input) {
    int number = double.parse(input).toInt();
    final formatter = NumberFormat('#,###', 'id_ID');
    return formatter.format(number);
  }

  String terbilang(String input) {
    int number = double.parse(input).toInt();
    if (number.isNaN) return "Input must be a number";

    final satuan = [
      "",
      "Satu",
      "Dua",
      "Tiga",
      "Empat",
      "Lima",
      "Enam",
      "Tujuh",
      "Delapan",
      "Sembilan",
      "Sepuluh",
      "Sebelas",
    ];

    String toWords(int n) {
      if (n < 12) {
        return satuan[n];
      } else if (n < 20) {
        return '${toWords(n - 10)} Belas';
      } else if (n < 100) {
        return '${toWords(n ~/ 10)} Puluh ${toWords(n % 10)}';
      } else if (n < 200) {
        return 'Seratus ${toWords(n - 100)}';
      } else if (n < 1000) {
        return '${toWords(n ~/ 100)} Ratus ${toWords(n % 100)}';
      } else if (n < 2000) {
        return 'Seribu ${toWords(n - 1000)}';
      } else if (n < 1000000) {
        return '${toWords(n ~/ 1000)} Ribu ${toWords(n % 1000)}';
      } else if (n < 1000000000) {
        return '${toWords(n ~/ 1000000)} Juta ${toWords(n % 1000000)}';
      } else if (n < 1000000000000) {
        return '${toWords(n ~/ 1000000000)} Miliar ${toWords(n % 1000000000)}';
      } else {
        return 'Angka terlalu besar';
      }
    }

    return '${toWords(number.toInt()).trim()} Rupiah';
  }
}
