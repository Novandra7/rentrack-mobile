import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/user_provider.dart';

class AccountScreenNew extends StatelessWidget {
  const AccountScreenNew({super.key});

  PreferredSizeWidget get appBar => AppBar(
    title: Text('Account'),
    actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_vert))],
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 15,
      children: [
        Stack(
          children: [
            Container(
              height: 140,
              color: Theme.of(context).colorScheme.primary,
            ),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withAlpha(50),
                      spreadRadius: 2,
                      blurRadius: 7,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                width: MediaQuery.of(context).size.width * 0.85,
                margin: EdgeInsets.only(top: 40),
                padding: EdgeInsets.symmetric(vertical: 23, horizontal: 44),
                child: Consumer<UserProvider>(
                  builder: (context, user, child) => Column(
                    spacing: 10,
                    children: [
                      CircleAvatar(radius: 45, child: Icon(Icons.person)),
                      Column(
                        children: [
                          Text(user.user!.username),
                          Text(user.user!.email),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 23, horizontal: 20),
          width: MediaQuery.of(context).size.width * 0.85,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha(50),
                spreadRadius: 2,
                blurRadius: 7,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            spacing: 14,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Settings',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  border: Border.all(
                    color: Colors.grey.shade300,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  onTap: () => context.pushNamed('edit-profile'),
                  title: Text('Edit Profile'),
                  leading: Icon(Icons.edit),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  border: Border.all(
                    color: Colors.grey.shade300,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  onTap: () => context.pushNamed('notification'),
                  title: Text('Notifications'),
                  leading: Icon(Icons.notifications),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  border: Border.all(
                    color: Colors.grey.shade300,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text('Save'),
                  leading: Icon(Icons.bookmark),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  border: Border.all(
                    color: Colors.grey.shade300,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text('About'),
                  leading: Icon(Icons.info_outline_rounded),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
