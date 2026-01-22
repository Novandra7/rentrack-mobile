import 'package:rentrack/models/rental_model.dart';

class DetailRentalModel extends RentalModel {
  final VehicleModel vehicle;
  final List<AttachmentModel> attachments;

  DetailRentalModel({
    required super.id,
    required super.spkNumber,
    required super.vehicleId,
    required super.locationId,
    required super.userWorkUnitId,
    required super.startRent,
    required super.endRent,
    required super.rentPrice,
    required super.rentStatus,
    required super.note,
    required super.createdBy,
    required super.updatedBy,
    required super.createdAt,
    required super.updatedAt,
    required super.fuelType,
    required super.vehicleType,
    required super.vehicleMerk,
    required super.vehicleModel,
    required super.vendorName,
    required super.manufactureYear,
    required super.licensePlate,
    required super.vehicleCompanyNumber,
    required super.location,
    required super.locationDetail,
    required super.workUnitCode,
    required super.workUnitName,
    required this.vehicle,
    required this.attachments,
  });

  factory DetailRentalModel.fromJson(Map<String, dynamic> json) {
    return DetailRentalModel(
      id: json['id'],
      spkNumber: json['spk_number'],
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
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      fuelType: json['fuel_type'],
      vehicleType: json['vehicle_type'],
      vehicleMerk: json['vehicle_merk'],
      vehicleModel: json['vehicle_model'],
      vendorName: json['vendor_name'],
      manufactureYear: json['manufacture_year'],
      licensePlate: json['license_plate'],
      vehicleCompanyNumber: json['vehicle_company_number'],
      location: json['location'],
      locationDetail: json['location_detail'],
      workUnitCode: json['work_unit_code'],
      workUnitName: json['work_unit_name'],
      attachments:
          (json['attachment'] as List?)
              ?.map((a) => AttachmentModel.fromJson(a))
              .toList() ??
          [],

      vehicle: VehicleModel.fromJson(json['vehicle']),
    );
  }
  dynamic operator [](String key) {
    final map = {
      'id': id,
      'spkNumber': spkNumber,
      'startRent': startRent,
      'endRent': endRent,
      'rentPrice': rentPrice,
      'note': note,
      'vehicle': vehicle,
      'attachments': attachments,
    };

    if (!map.containsKey(key)) {
      throw ArgumentError('Property $key tidak ditemukan');
    }
    return map[key];
  }
}

class VehicleModel {
  final String id;
  final String fuelTypeId;
  final String vehicleTypeId;
  final String vehicleModelId;
  final String vendorId;
  final String manufactureYear;
  final String licensePlate;
  final String vehicleCompanyNumber;
  final String fuelType;
  final String vehicleType;
  final String vehicleMerk;
  final String vehicleModel;
  final String vendorName;
  final List<AttachmentModel> attachments;

  VehicleModel({
    required this.id,
    required this.fuelTypeId,
    required this.vehicleTypeId,
    required this.vehicleModelId,
    required this.vendorId,
    required this.manufactureYear,
    required this.licensePlate,
    required this.vehicleCompanyNumber,
    required this.fuelType,
    required this.vehicleType,
    required this.vehicleMerk,
    required this.vehicleModel,
    required this.vendorName,
    required this.attachments,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      id: json['id'],
      fuelTypeId: json['fuel_type_id'],
      vehicleTypeId: json['vehicle_type_id'],
      vehicleModelId: json['vehicle_model_id'],
      vendorId: json['vendor_id'],
      manufactureYear: json['manufacture_year'],
      licensePlate: json['license_plate'],
      vehicleCompanyNumber: json['vehicle_company_number'],
      fuelType: json['fuel_type'],
      vehicleType: json['vehicle_type'],
      vehicleMerk: json['vehicle_merk'],
      vehicleModel: json['vehicle_model'],
      vendorName: json['vendor_name'],
      attachments:
          (json['attachment'] as List?)
              ?.map((a) => AttachmentModel.fromJson(a))
              .toList() ??
          [],
    );
  }
}

class AttachmentModel {
  final String id;
  final String attachableId;
  final String attachableType;
  final bool isExternal;
  final String fileName;
  final String filePath;
  final String mimeType;
  final int fileSize;
  final String? urlExternal;
  final String? description;

  AttachmentModel({
    required this.id,
    required this.attachableId,
    required this.attachableType,
    required this.isExternal,
    required this.fileName,
    required this.filePath,
    required this.mimeType,
    required this.fileSize,
    this.urlExternal,
    this.description,
  });

  factory AttachmentModel.fromJson(Map<String, dynamic> json) {
    return AttachmentModel(
      id: json['id'],
      attachableId: json['attachable_id'],
      attachableType: json['attachable_type'],
      isExternal: json['is_external'] == 1,
      fileName: json['file_name'],
      filePath: json['file_path'],
      mimeType: json['mime_type'],
      fileSize: json['file_size'],
      urlExternal: json['url_external'],
      description: json['description'],
    );
  }
}
