import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import '../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final TextEditingController
      emailController =
      TextEditingController();

  final TextEditingController
      passwordController =
      TextEditingController();

  bool obscurePassword = true;
  bool rememberMe = false;

  void login() {

    if (emailController.text.trim().isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text('Please enter email'),
        ),
      );

      return;
    }

    if (passwordController.text
        .trim()
        .isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
              'Please enter password'),
        ),
      );

      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const DashboardScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text('EstateFLOW CRM'),

        actions: [

          IconButton(
            icon: Icon(
              Theme.of(context)
                          .brightness ==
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

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(24),

        child: Column(

          children: [

            const SizedBox(height: 40),

            const Icon(
              Icons.business,
              size: 90,
              color: Colors.indigo,
            ),

            const SizedBox(height: 20),

            const Text(
              'EstateFLOW CRM',
              style: TextStyle(
                fontSize: 30,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Manage Leads Smarter',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 40),

            TextField(

              controller:
                  emailController,

              keyboardType:
                  TextInputType
                      .emailAddress,

              decoration:
                  InputDecoration(

                labelText: 'Email',

                prefixIcon:
                    const Icon(
                  Icons.email,
                ),

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius
                          .circular(
                    12,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(

              controller:
                  passwordController,

              obscureText:
                  obscurePassword,

              decoration:
                  InputDecoration(

                labelText:
                    'Password',

                prefixIcon:
                    const Icon(
                  Icons.lock,
                ),

                suffixIcon:
                    IconButton(

                  icon: Icon(
                    obscurePassword
                        ? Icons
                            .visibility
                        : Icons
                            .visibility_off,
                  ),

                  onPressed: () {

                    setState(() {

                      obscurePassword =
                          !obscurePassword;

                    });

                  },
                ),

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius
                          .circular(
                    12,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Row(

              children: [

                Checkbox(

                  value:
                      rememberMe,

                  onChanged:
                      (value) {

                    setState(() {

                      rememberMe =
                          value ??
                              false;

                    });

                  },
                ),

                const Text(
                  'Remember Me',
                ),

                const Spacer(),

                TextButton(

                  onPressed: () {

                    ScaffoldMessenger
                            .of(context)
                        .showSnackBar(

                      const SnackBar(
                        content: Text(
                          'Forgot Password feature coming soon',
                        ),
                      ),

                    );

                  },

                  child: const Text(
                    'Forgot Password?',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(

              width:
                  double.infinity,

              height: 55,

              child:
                  ElevatedButton(

                onPressed: login,

                child: const Text(

                  'LOGIN',

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            Text(
              'EstateFLOW CRM v1.0',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}