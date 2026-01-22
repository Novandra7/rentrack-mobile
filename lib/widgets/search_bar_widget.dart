import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/api/detail_rental_provider.dart';
import 'package:go_router/go_router.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  void filter() {}

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await showSearch(context: context, delegate: MySearchDelegate());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: const [
            Icon(Icons.search, color: Colors.grey),
            SizedBox(width: 8),
            Text("Search", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class MySearchDelegate extends SearchDelegate {
  @override
  String? get searchFieldLabel => 'NPK';

  @override
  InputDecorationTheme? get searchFieldDecorationTheme => InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey[200],
    contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
    hintStyle: TextStyle(color: Colors.grey),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  );

  @override
  List<Widget> buildActions(BuildContext context) {
    return [IconButton(icon: Icon(Icons.clear), onPressed: () => query = '')];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => context.pop(),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Center(child: Text("Hasil: $query"));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final items = context
        .watch<DetailRentalProvider>()
        .data
        .where(
          (item) => item.spkNumber.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(items[index].spkNumber),
          onTap: () {
            query = items[index].spkNumber;
            close(context, null);
            context.pushNamed('detail', extra: items[index]);
          },
        );
      },
    );
  }
}
