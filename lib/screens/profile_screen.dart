import 'package:flutter/material.dart';
import '../main.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  String name = 'Harish Athithya';
  String email = 'harish@gmail.com';
  String phone = '+91 9876543210';

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Profile'),

        actions: [

          IconButton(

            icon: Icon(
              Theme.of(context).brightness ==
                      Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),

            onPressed: () {
              MyApp.of(context)
                  ?.toggleTheme();
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const CircleAvatar(
              radius: 50,
              child: Icon(
                Icons.person,
                size: 50,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'CRM Executive',
            ),

            const SizedBox(height: 30),

            ListTile(
              leading:
                  const Icon(Icons.email),
              title: Text(email),
            ),

            ListTile(
              leading:
                  const Icon(Icons.phone),
              title: Text(phone),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(

              onPressed: () async {

                final result =
                    await Navigator.push(

                  context,

                  MaterialPageRoute(
                    builder: (context) =>
                        EditProfileScreen(
                      name: name,
                      email: email,
                      phone: phone,
                    ),
                  ),
                );

                if (result != null) {

                  setState(() {

                    name =
                        result['name'];

                    email =
                        result['email'];

                    phone =
                        result['phone'];

                  });
                }
              },

              icon: const Icon(
                Icons.edit,
              ),

              label: const Text(
                'Edit Profile',
              ),
            ),
          ],
        ),
      ),
    );
  }
}