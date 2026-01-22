import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rentrack/models/detail_rental_model.dart';
import 'package:rentrack/services/api_service.dart';

class ShowDetailScreen extends StatelessWidget {
  final DetailRentalModel data;
  const ShowDetailScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contract Detail')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 20),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(15),
                      spreadRadius: 2,
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rental Information',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Divider(color: Colors.black.withAlpha(75)),
                    const SizedBox(height: 10),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(1),
                        1: FixedColumnWidth(10),
                        2: FlexColumnWidth(1),
                      },
                      defaultVerticalAlignment: TableCellVerticalAlignment.top,
                      children: [
                        _buildTableRow('SPK Number', data.spkNumber),
                        _buildTableRow('User Work Unit', data.workUnitName),
                        _buildTableRow('Location', data.locationDetail),
                        _buildTableRow('Note', data.note),
                        _buildTableRow('Start Contract', data.startRent),
                        _buildTableRow('End Contract', data.endRent),
                        _buildTableRow(
                          'Contract Value',
                          data.formatNumber(data.rentPrice),
                        ),
                        _buildTableRow(
                          'Amount in Words',
                          data.terbilang(data.rentPrice),
                        ),
                        _buildTableRow('Rent Status', data.rentStatus),
                      ],
                    ),
                    if (data.attachments.isNotEmpty)
                      Opacity(
                        opacity: 0.5,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Flexible(
                              child: Divider(
                                thickness: 1,
                                color: Colors.black.withAlpha(75),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: Text('Additional Information'),
                            ),
                            Flexible(
                              child: Divider(
                                thickness: 1,
                                color: Colors.black.withAlpha(75),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 30),
                padding: const EdgeInsets.all(20),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(15),
                      spreadRadius: 2,
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Vehicle Information',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Divider(color: Colors.black.withAlpha(75)),
                    const SizedBox(height: 10),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(4),
                        1: FixedColumnWidth(10),
                        2: FlexColumnWidth(2),
                      },
                      defaultVerticalAlignment: TableCellVerticalAlignment.top,
                      children: [
                        _buildTableRow('License Plate', data.licensePlate),
                        _buildTableRow(
                          'Vehicle Company Number',
                          data.vehicleCompanyNumber,
                        ),
                        _buildTableRow('Fuel Type', data.fuelType),
                        _buildTableRow('Vehicle Type', data.vehicleType),
                        _buildTableRow('Vehicle Brand', data.vehicleMerk),
                        _buildTableRow('Vehicle Model', data.vehicleModel),
                        _buildTableRow(
                          'Manufacture Year',
                          data.manufactureYear,
                        ),
                      ],
                    ),
                    if (data.vehicle.attachments.isNotEmpty)
                      Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Opacity(
                            opacity: 0.5,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Flexible(
                                  child: Divider(
                                    thickness: 1,
                                    color: Colors.black.withAlpha(75),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                  ),
                                  child: Text('Additional Information'),
                                ),
                                Flexible(
                                  child: Divider(
                                    thickness: 1,
                                    color: Colors.black.withAlpha(75),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Wrap(
                            spacing: 10,
                            children: data.vehicle.attachments.map((element) {
                              final url = ApiService.buildFileUrl(
                                element.fileName,
                              );
                              return element.mimeType.split('/')[0] == 'image'
                                  ? GestureDetector(
                                      onTap: () => context.pushNamed(
                                        'view-image',
                                        extra: {
                                          'imageProvider': NetworkImage(url),
                                          'imageName': url,
                                        },
                                      ),
                                      child: Hero(
                                        tag: 'preview',
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.network(
                                            url,
                                            width: 100,
                                            height: 100,
                                            fit: BoxFit.cover,
                                            loadingBuilder: (context, child, loadingProgress) {
                                              if (loadingProgress == null)
                                                return child;
                                              return SizedBox(
                                                width: 100,
                                                height: 100,
                                                child: Center(
                                                  child: CircularProgressIndicator(
                                                    value:
                                                        loadingProgress
                                                                .expectedTotalBytes !=
                                                            null
                                                        ? loadingProgress
                                                                  .cumulativeBytesLoaded /
                                                              loadingProgress
                                                                  .expectedTotalBytes!
                                                        : null,
                                                  ),
                                                ),
                                              );
                                            },
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return Container(
                                                    width: 100,
                                                    height: 100,
                                                    color: Colors.grey[300],
                                                    child: const Icon(
                                                      Icons.broken_image,
                                                      color: Colors.grey,
                                                    ),
                                                  );
                                                },
                                          ),
                                        ),
                                      ),
                                    )
                                  : GestureDetector(
                                      onTap: () => context.pushNamed(
                                        'view-pdf',
                                        extra: {'url': url},
                                      ),
                                      child: Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          color: Colors.grey[200],
                                          border: Border.all(
                                            color: Colors.grey.shade400,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.picture_as_pdf,
                                          color: Colors.red,
                                          size: 40,
                                        ),
                                      ),
                                    );
                            }).toList(),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TableRow _buildTableRow(String label, String? value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        const Padding(padding: EdgeInsets.only(bottom: 12), child: Text(':')),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(value ?? '-', softWrap: true),
        ),
      ],
    );
  }
}
