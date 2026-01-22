import 'package:flutter/material.dart';
import 'package:rentrack/widgets/accordion/accordion_widget.dart';

class ViewAllScreen extends StatefulWidget {
  final List<dynamic> data;
  final List<String> filterOptions;

  const ViewAllScreen({
    super.key,
    required this.data,
    this.filterOptions = const ['spkNumber', 'startRent', 'endRent'],
  });

  @override
  State<ViewAllScreen> createState() => _ViewAllScreenState();
}

class _ViewAllScreenState extends State<ViewAllScreen> {
  bool sortAscending = true;
  String? selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.filterOptions.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View All')),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Transform.scale(
                    scale: 0.75,
                    child: dropDownButton(widget.filterOptions),
                  ),

                  SizedBox(
                    height: 15,
                    child: VerticalDivider(
                      thickness: 1,
                      width: 10,
                      color: Colors.black,
                    ),
                  ),

                  Transform.scale(
                    scale: 0.75,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          sortAscending = !sortAscending;
                        });
                      },
                      icon: sortAscending
                          ? const Icon(Icons.arrow_upward_rounded)
                          : const Icon(Icons.arrow_downward_rounded),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              AccordionWidget(data: _getFilteredAndSortedData(), getAll: true),
            ],
          ),
        ),
      ),
    );
  }

  DropdownButton<String> dropDownButton(List<String> options) {
    return DropdownButton<String>(
      value: selectedValue,
      alignment: Alignment.centerRight,
      underline: const SizedBox(),
      icon: SizedBox.shrink(),
      items: options
          .map(
            (opt) => DropdownMenuItem(
              value: opt,
              child: Text(camelCaseToTitle(opt)),
            ),
          )
          .toList(),
      selectedItemBuilder: (context) {
        return options
            .map(
              (item) => Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.filter_list),
                  SizedBox(width: 6),
                  Text(camelCaseToTitle(item)),
                ],
              ),
            )
            .toList();
      },

      onChanged: (value) {
        setState(() {
          selectedValue = value;
        });
      },
    );
  }

  List<dynamic> _getFilteredAndSortedData() {
    List<dynamic> filteredData = List.from(widget.data);

    filteredData.sort((a, b) {
      var aValue = a[selectedValue];
      var bValue = b[selectedValue];

      if (aValue is String && bValue is String) {
        return sortAscending
            ? aValue.compareTo(bValue)
            : bValue.compareTo(aValue);
      } else if (aValue is DateTime && bValue is DateTime) {
        return sortAscending
            ? aValue.compareTo(bValue)
            : bValue.compareTo(aValue);
      } else if (aValue is num && bValue is num) {
        return sortAscending
            ? aValue.compareTo(bValue)
            : bValue.compareTo(aValue);
      } else {
        return 0;
      }
    });
    return filteredData;
  }

  String camelCaseToTitle(String text) {
    final regex = RegExp(r'(?<=[a-z])(?=[A-Z])');
    final words = text.split(regex);

    final capitalizedWords = words
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join(' ');

    return capitalizedWords;
  }
}
