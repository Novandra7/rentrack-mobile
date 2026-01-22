import 'package:flutter/material.dart';
import 'package:rentrack/models/expansion_panel_model.dart';

class AccordionWidget extends StatefulWidget {
  final List<dynamic> data;
  final bool getAll;
  const AccordionWidget({super.key, required this.data, required this.getAll});

  @override
  State<AccordionWidget> createState() => _AccordionWidgetState();
}

class _AccordionWidgetState extends State<AccordionWidget> {
  late List<ExpansionPanelModel> _data;

  @override
  void initState() {
    super.initState();
    _data = ExpansionPanelModel.generate(widget.data);
  }

  @override
  void didUpdateWidget(AccordionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data != widget.data) {
      _data = ExpansionPanelModel.generate(widget.data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade400, width: 0.2),
        boxShadow: [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            spreadRadius: 2,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ExpansionPanelList(
          animationDuration: Duration(milliseconds: 500),
          elevation: 0,
          materialGapSize: 1,
          expandedHeaderPadding: EdgeInsets.all(0),
          expansionCallback: (panelIndex, isExpanded) => setState(() {
            _data[panelIndex].isExpanded = isExpanded;
          }),
          children: [
            for (var item in (widget.getAll ? _data : _data.take(3)))
              ExpansionPanel(
                headerBuilder: (context, isExpanded) {
                  return item.headerValue;
                },
                body: item.bodyValue,
                isExpanded: item.isExpanded,
                canTapOnHeader: item.canTapOnHeader,
              ),
          ],
        ),
      ),
    );
  }
}
