class WorkUnitModel {
  final String id;
  final String workUnitName;
  final String workUnitCode;
  final String createdBy;
  final String? updatedBy;
  final String? deletedBy;
  final String createdAt;
  final String? updatedAt;
  final String? deletedAt;

  WorkUnitModel({
    required this.id,
    required this.workUnitName,
    required this.workUnitCode,
    required this.createdBy,
    this.updatedBy,
    this.deletedBy,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory WorkUnitModel.fromJson(json) {
    return WorkUnitModel(
      id: json['id'].toString(),
      workUnitName: json['work_unit_name'],
      workUnitCode: json['work_unit_code'],
      createdBy: json['created_by'].toString(),
      updatedBy: json['updated_by']?.toString(),
      deletedBy: json['deleted_by']?.toString(),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
    );
  }
}
