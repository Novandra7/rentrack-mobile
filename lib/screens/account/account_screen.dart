import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/models/user_model.dart';
import 'package:rentrack/providers/user_provider.dart';
import 'package:rentrack/widgets/input_field_widget.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  late TextEditingController nameController;
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController workUnitController;
  bool hasChanged = false;

  @override
  void initState() {
    final user = context.read<UserProvider>().user;
    nameController = TextEditingController(text: user?.name);
    usernameController = TextEditingController(text: user?.username);
    emailController = TextEditingController(text: user?.email);
    workUnitController = TextEditingController(
      text: user?.workUnit?.workUnitName,
    );
    for (var controller in [
      nameController,
      usernameController,
      emailController,
      workUnitController,
    ]) {
      controller.addListener(() => _checkChanges(user));
    }
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    workUnitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Column(
          children: [
            Text(
              'Edit Profile',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(radius: 50),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      print('ganti profil');
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.primary,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                      ),
                      padding: EdgeInsets.all(5),
                      child: Icon(Icons.edit),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 15,
              children: [
                InputFieldWidget(label: 'Name', controller: nameController),
                InputFieldWidget(
                  label: 'Username',
                  controller: usernameController,
                ),
                InputFieldWidget(label: 'Email', controller: emailController),
                InputFieldWidget(
                  label: 'Work Unit',
                  controller: workUnitController,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: hasChanged
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                  onPressed: hasChanged ? () => print("Save pressed") : null,
                  child: Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _checkChanges(UserModel? user) {
    final changed =
        nameController.text != (user?.name ?? '') ||
        usernameController.text != (user?.username ?? '') ||
        emailController.text != (user?.email ?? '') ||
        workUnitController.text != (user?.workUnit?.workUnitName ?? '');
    if (changed != hasChanged) {
      setState(() => hasChanged = changed);
    }
  }
}
