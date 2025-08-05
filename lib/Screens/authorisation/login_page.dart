import 'package:chatify/firebase/repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final Repository repo = Repository();

  late final TextEditingController _emailcontroller;

  late final TextEditingController _passcontroller;

  @override
  void initState() {
    super.initState();
    _emailcontroller = TextEditingController();
    _passcontroller = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailcontroller.dispose();
    _passcontroller.dispose();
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

              print(email);
              print(pass);

              if (email.isEmpty || pass.isEmpty) {
                Get.snackbar(
                  'All Fields Are Required',
                  'Cannot Submit Empty fields',
                  snackPosition: SnackPosition.BOTTOM,
                );
                print('in if block if email or pass is empty');

                return;
              }
              Get.dialog(
                Center(child: CircularProgressIndicator()),
                barrierDismissible: false,
              );

              try {
                print('in try block');
                final result = await repo.login(email: email, password: pass);
                Get.back();

                if (result.authentication_result) {
                  Get.toNamed('/auth_checker');
                } else {
                  Get.snackbar(
                    result.message ?? '',
                    '',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                }
              } catch (e) {
                Get.back();
                Get.snackbar(
                  'Something Went Wrong',
                  'Try again in a few Moments',
                );
              }
            },
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Color(0xff150466)),
            ),
            child: Text('Login', style: Theme.of(context).textTheme.bodyMedium),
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
                    'Login to Continue ',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 5),

                  Text(
                    'Please sign in to your account ',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 20),

                  //* lottie animations:
                  LottieBuilder.network(
                    'https://lottie.host/fa8c9569-685a-458f-b4f2-f7e73d810ee7/2atf0dCtcw.json',
                  ),

                  const SizedBox(height: 35),
                  //textfield 1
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
                        'Dont have an Account?',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/registration_page');
                        },
                        child: Text(
                          'Register',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
