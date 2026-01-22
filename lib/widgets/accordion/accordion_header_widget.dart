import 'package:flutter/material.dart';

class AccordionHeaderWidget extends StatelessWidget {
  final String title;
  final String licensePlate;
  final String vehicleCompanyNumber;
  final String endDate;
  const AccordionHeaderWidget({
    super.key,
    required this.title,
    required this.licensePlate,
    required this.vehicleCompanyNumber,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.car_rental),
      title: Text(title),
      subtitle: Text('$licensePlate/$vehicleCompanyNumber'),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Text("End Rent:"), Text(endDate)],
      ),
    );
  }
}
