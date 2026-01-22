import 'package:rentrack/widgets/accordion/accordion_body_widget.dart';
import 'package:rentrack/widgets/accordion/accordion_header_widget.dart';

class ExpansionPanelModel {
  AccordionBodyWidget bodyValue;
  AccordionHeaderWidget headerValue;
  bool isExpanded;
  bool canTapOnHeader;

  ExpansionPanelModel({
    required this.bodyValue,
    required this.headerValue,
    this.isExpanded = false,
    this.canTapOnHeader = true,
  });

  static List<ExpansionPanelModel> generate(List<dynamic> data) {
    return List<ExpansionPanelModel>.generate(data.length, (int index) {
      return ExpansionPanelModel(
        bodyValue: AccordionBodyWidget(data: data[index]),
        headerValue: AccordionHeaderWidget(
          title: data[index].spkNumber,
          licensePlate: data[index].licensePlate,
          vehicleCompanyNumber: data[index].vehicleCompanyNumber,
          endDate: data[index].endRent,
        ),
      );
    });
  }
}
