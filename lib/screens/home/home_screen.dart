import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/api/avg_duration_provider.dart';
import 'package:rentrack/providers/api/detail_rental_provider.dart';
import 'package:rentrack/providers/api/notification_provider.dart';
import 'package:rentrack/providers/user_provider.dart';
import 'package:rentrack/providers/api/vehicle_active_provider.dart';
import 'package:rentrack/providers/api/vehicle_rent_provider.dart';
import 'package:rentrack/widgets/accordion/accordion_widget.dart';
import 'package:rentrack/widgets/buttons/outlined_button_widget.dart';
import 'package:rentrack/widgets/card/card_future_widget.dart';
import 'package:rentrack/widgets/search_bar_widget.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  PreferredSizeWidget get appBar => AppBar(title: Text('Home'));

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });
    final date = DateFormat('EEE, MMM d yyyy').format(DateTime.now());

    return Column(
      spacing: 35,
      children: [
        Container(
          margin: EdgeInsetsGeometry.only(top: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(date, style: TextStyle(fontWeight: FontWeight.w100)),
                  Consumer<UserProvider>(
                    builder: (context, user, child) => Text(
                      "Hi, ${user.user!.username}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                  ),
                ],
              ),
              CircleAvatar(radius: 25, child: Icon(Icons.person)),
            ],
          ),
        ),
        SearchBarWidget(),
        SingleChildScrollView(
          clipBehavior: Clip.none,
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 12,
            children: [
              Consumer<VehicleActiveProvider>(
                builder: (context, vehicleActive, child) => CardFutureWidget(
                  title: "Vehicle Active",
                  icon: Icons.car_crash,
                  provider: vehicleActive,
                  valueFormatter: (value) => value.first.toString(),
                ),
              ),
              Consumer<VehicleRentProvider>(
                builder: (context, activeRentalValue, child) =>
                    CardFutureWidget(
                      title: "Active Rental Value",
                      icon: Icons.car_crash,
                      provider: activeRentalValue,
                      valueFormatter: (value) => value.first,
                    ),
              ),
              Consumer<DetailRentalProvider>(
                builder: (context, rental, child) => CardFutureWidget(
                  title: "End Contract This Year",
                  icon: Icons.car_crash,
                  provider: rental,
                  valueFormatter: (value) => value.length.toString(),
                ),
              ),
              Consumer<AvgDurationProvider>(
                builder: (context, avgDuration, child) => CardFutureWidget(
                  title: "Avg. Contract Duration",
                  icon: Icons.car_crash,
                  provider: avgDuration,
                  valueFormatter: (value) => value.first,
                ),
              ),
            ],
          ),
        ),

        Column(
          spacing: 15,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Notification",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),

                Consumer<NotificationProvider>(
                  builder: (context, notification, child) =>
                      OutlinedButtonWidget(
                        label: 'View All',
                        isLoading: notification.isLoading,
                        onPressedAction: () =>
                            context.pushNamed('notification'),
                      ),
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade300,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Consumer<NotificationProvider>(
                builder: (context, notification, child) => InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    if (notification.data.isNotEmpty) {
                      final data = context
                          .read<DetailRentalProvider>()
                          .data
                          .firstWhere(
                            (element) =>
                                element.id ==
                                notification.data.last.payload.rentalId,
                          );
                      context.pushNamed('detail', extra: data);
                    }
                  },
                  child: notification.isLoading
                      ? shimmerListTile()
                      : ListTile(
                          tileColor: Colors.white,
                          leading: Icon(Icons.notifications_outlined),
                          title: Text(
                            notification.data.isNotEmpty
                                ? notification.data.last.title
                                : "No notifications yet",
                          ),
                          subtitle: notification.data.isNotEmpty
                              ? Text(notification.data.last.body)
                              : null,
                          trailing: notification.data.isNotEmpty
                              ? Transform.translate(
                                  offset: const Offset(0, 12),
                                  child: Text(
                                    DateFormat.Hm().format(
                                      DateTime.parse(
                                        notification.data.last.sentAt,
                                      ),
                                    ),
                                  ),
                                )
                              : null,
                        ),
                ),
              ),
            ),
          ],
        ),

        Container(
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "End Contract This Year",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Consumer<DetailRentalProvider>(
                builder: (context, rental, child) => OutlinedButtonWidget(
                  label: 'View All',
                  isLoading: rental.isLoading,
                  onPressedAction: () =>
                      context.pushNamed('view', extra: rental.data),
                ),
              ),
            ],
          ),
        ),
        Consumer<DetailRentalProvider>(
          builder: (context, rental, child) {
            print('rental data ${rental.data}');
            return rental.isLoading
                ? Center(child: CircularProgressIndicator())
                : AccordionWidget(data: rental.data, getAll: false);
          },
        ),
      ],
    );
  }

  ListTile shimmerListTile() {
    return ListTile(
      tileColor: Colors.white,
      leading: const Icon(Icons.notifications_outlined),
      title: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          height: 16,
          width: double.infinity,
          color: Colors.grey.shade300,
        ),
      ),
      subtitle: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          height: 14,
          width: double.infinity,
          margin: const EdgeInsets.only(top: 4),
          color: Colors.grey.shade300,
        ),
      ),
    );
  }
}
