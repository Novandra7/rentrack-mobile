import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/api/detail_rental_provider.dart';
import 'package:rentrack/providers/api/notification_provider.dart';
import 'package:intl/intl.dart';
import 'package:collection/collection.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool sortAscending = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notification')),
      body: Consumer<NotificationProvider>(
        builder: (context, notifProvider, child) {
          if (notifProvider.data.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada notifikasi",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          final groupedNotification = groupBy(
            notifProvider.data,
            (notif) =>
                DateFormat('yyyy-MM-dd').format(DateTime.parse(notif.sentAt)),
          ).entries.toList();

          groupedNotification.sort((a, b) {
            final dateA = DateTime.parse(a.key);
            final dateB = DateTime.parse(b.key);
            return sortAscending
                ? dateB.compareTo(dateA) // Descending
                : dateA.compareTo(dateB); // Ascending
          });

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RefreshIndicator(
              onRefresh: () => _refreshData(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: groupedNotification.length,
                      itemBuilder: (context, index) {
                        final dateKey = groupedNotification[index].key;
                        final notifList = groupedNotification[index].value;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    DateFormat(
                                      "EEE, dd MMM yyyy",
                                    ).format(DateTime.parse(dateKey)),
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                  if (index == 0)
                                    Transform.scale(
                                      scale: 0.75,
                                      child: IconButton(
                                        onPressed: () => setState(() {
                                          sortAscending = !sortAscending;
                                        }),
                                        icon: sortAscending
                                            ? const Icon(
                                                Icons.arrow_upward_rounded,
                                              )
                                            : const Icon(
                                                Icons.arrow_downward_rounded,
                                              ),
                                      ),
                                    ),
                                ],
                              ),
                            ),

                            ...notifList.map<Widget>((e) {
                              return Card(
                                child: dismissible(
                                  e.id,
                                  ListTile(
                                    onTap: () {
                                      final data = context
                                          .read<DetailRentalProvider>()
                                          .data
                                          .firstWhere(
                                            (element) =>
                                                element.id ==
                                                e.payload.rentalId,
                                          );
                                      context.pushNamed('detail', extra: data);
                                    },
                                    leading: const Icon(
                                      Icons.notifications_outlined,
                                    ),
                                    title: Text(e.title),
                                    subtitle: Text(e.body),
                                    trailing: Transform.translate(
                                      offset: const Offset(0, 12),
                                      child: Text(
                                        DateFormat.Hm().format(
                                          DateTime.parse(e.sentAt),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Dismissible dismissible(String key, ListTile listTile) {
    return Dismissible(
      key: Key(key),
      direction: DismissDirection.endToStart,
      background: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.red,
        ),
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        context.read<NotificationProvider>().removeData(key);
      },
      child: listTile,
    );
  }

  Future<void> _refreshData() async {
    await Future.delayed(Duration(seconds: 2)); // simulasi loading
    context.read<NotificationProvider>().fetchData();
  }
}
