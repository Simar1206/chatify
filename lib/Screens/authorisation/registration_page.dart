import 'package:chatify/firebase/repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPage();
}

class _RegistrationPage extends State<RegistrationPage> {
  final Repository repo = Repository();

  late final TextEditingController _emailcontroller;
  late final TextEditingController _namecontroller;
  late final TextEditingController _passcontroller;

  @override
  void initState() {
    super.initState();
    _emailcontroller = TextEditingController();
    _passcontroller = TextEditingController();
    _namecontroller = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailcontroller.dispose();
    _passcontroller.dispose();
    _namecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0b0236),
      bottomSheet: Container(
        decoration: BoxDecoration(color: Color(0xff0b0236)),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () async {
              String email = _emailcontroller.text.trim();
              String pass = _passcontroller.text.trim();
              String name = _namecontroller.text.trim();

              if (_emailcontroller.text.isEmpty ||
                  _passcontroller.text.isEmpty ||
                  _namecontroller.text.isEmpty) {
                Get.snackbar(
                  'All Fields Are Required',
                  'Cannot Submit Empty fields',
                  snackPosition: SnackPosition.BOTTOM,
                );
                return;
              }
              Get.dialog(
                Center(child: CircularProgressIndicator()),
                barrierDismissible: false,
              );

              try {
                final result = await repo.register(
                  email: email,
                  password: pass,
                  fullname: name,
                );
                Get.back();

                if (result.authentication_result) {
                  Get.snackbar(
                    'Authentication Successfull',
                    'Please log in to continue',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                  Navigator.pushNamed(context, '/login_page');
                } else {
                  Get.snackbar(result.message ?? '', '');
                }
              } catch (e) {
                Get.back();
                Get.snackbar('Something Went Wrong ', 'Try again lAter');
              }
            },
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Color(0xff150466)),
            ),
            child: Text(
              'Register',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //*title
                  Text(
                    'Create your new account',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 5),

                  Text(
                    'Create an account to discover seamless connectivity',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 20),

                  //* lottie animations:
                  LottieBuilder.network(
                    'https://lottie.host/f083c919-a48a-491a-b150-cb6eddf3ac2d/CFabFqZUiU.json',
                  ),

                  const SizedBox(height: 35),
                  //textfield 1
                  Text(
                    'Username',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 5),
                  TextField(
                    style: TextStyle(color: Colors.black),
                    controller: _namecontroller,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                  //textfield 2
                  const SizedBox(height: 15),
                  Text('Email', style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 5),
                  TextField(
                    style: TextStyle(color: Colors.black),
                    controller: _emailcontroller,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  //textfield 2
                  Text(
                    'Password',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 5),
                  TextField(
                    style: TextStyle(color: Colors.black),
                    controller: _passcontroller,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  //bottom Info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an Account ?',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/login_page');
                        },
                        child: Text(
                          'Login',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),

                  const SizedBox(height: 70),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
