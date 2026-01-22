import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rentrack/models/detail_rental_model.dart';
import 'package:rentrack/widgets/buttons/text_button_widget.dart';

class AccordionBodyWidget extends StatelessWidget {
  final DetailRentalModel data;

  const AccordionBodyWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      alignment: Alignment.centerLeft,
      child: Column(
        spacing: 2,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 17,
                color: Colors.black.withAlpha(100),
              ),
              Text(
                ' Information',
                style: TextStyle(color: Colors.black.withAlpha(100)),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.only(left: 21),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Start Rent: ${data.startRent}'),
                Text('Location: ${data.locationDetail}'),
                Text('Notes: ${data.note ?? "-"}'),
                const SizedBox(height: 8), // jarak antara teks dan tombol
                Align(
                  alignment: Alignment.centerRight, // tombol rata kanan
                  child: TextButtonWidget(
                    label: 'Show Detail',
                    onPressedAction: () =>
                        context.pushNamed('detail', extra: data),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
