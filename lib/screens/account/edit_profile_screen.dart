import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/models/user_model.dart';
import 'package:rentrack/providers/user_provider.dart';
import 'package:rentrack/services/api_service.dart';
import 'package:rentrack/widgets/input_field_widget.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController workUnitController;
  bool _isLoading = false;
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Account'),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_vert))],
      ),
      body: SingleChildScrollView(
        child: Column(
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
                    padding: EdgeInsets.symmetric(vertical: 30, horizontal: 44),
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircleAvatar(radius: 50, child: Icon(Icons.person)),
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
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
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
                spacing: 15,
                children: [
                  InputFieldWidget(
                    label: 'Username',
                    controller: usernameController,
                  ),
                  InputFieldWidget(label: 'Name', controller: nameController),
                  InputFieldWidget(label: 'Email', controller: emailController),
                  InputFieldWidget(
                    label: 'Work Unit',
                    controller: workUnitController,
                    enabled: false,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Consumer<UserProvider>(
                      builder: (context, user, child) => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          backgroundColor: hasChanged
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() => _isLoading = true);
                          ApiService(token: user.user!.token)
                              .updateProfile(
                                user.user!.id,
                                nameController.text,
                                usernameController.text,
                                emailController.text,
                                workUnitController.text,
                              )
                              .then((value) {
                                user.updateUser(
                                  name: nameController.text,
                                  username: usernameController.text,
                                  email: emailController.text,
                                );
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Profile Updated')),
                                );
                              })
                              .catchError((error) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(error.toString())),
                                );
                              })
                              .whenComplete(() {
                                setState(() => _isLoading = false);
                              });
                        },
                        child: _isLoading
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text('Save Changes'),
                      ),
                    ),
                  ),
                ],
              ),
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
        workUnitController.text != (user?.workUnit?.workUnitName ?? 'Null');
    if (changed != hasChanged) {
      setState(() => hasChanged = changed);
    }
  }
}
