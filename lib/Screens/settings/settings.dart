import 'package:chatify/firebase/repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SwitchController extends GetxController {
  RxBool currentswitchvalue = false.obs;
  void toggleSwitch(bool newState) {
    currentswitchvalue.value = newState;
    if (newState) {
      Get.snackbar(
        'Push Notification Enabled',
        'You have Enabled Push Notifications',
      );
    } else {
      Get.snackbar(
        'Push Notification Disabled',
        'You have Disabled Push Notifications',
      );
    }
  }
}

class LocationNotificController extends GetxController {
  RxBool currentswitchvalue = false.obs;
  void toggleSwitch(bool newState) {
    currentswitchvalue.value = newState;
    if (newState) {
      Get.snackbar('Location Enabled', 'You have Enabled Location');
    } else {
      Get.snackbar('Location Disabled', 'You have Disabled Location Services');
    }
  }
}

class SettingPage extends StatelessWidget {
  final Repository repo = Repository();
  SwitchController switchController = Get.put(SwitchController());
  LocationNotificController locationController = Get.put(
    LocationNotificController(),
  );
  SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.toNamed('/all_users_screen');
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        backgroundColor: Color(0xff0b0236),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        elevation: 10,
        title: Text(
          'Setting Page',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 44),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('PROFILE', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 8),
                PushNotificationsWidget(switchController: switchController),
                const SizedBox(height: 18),
                LocationWidget(locationController: locationController),
                const SizedBox(height: 18),
                FieldWithSpacingAndIcon(
                  title: 'Language',
                  Preffixlabel: 'English',
                  icon: Icons.keyboard_arrow_right,
                ),
                const SizedBox(height: 28),
                Text('OTHER', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 18),
                FieldWithSpacingAndIcon(
                  title: 'About Ticketis',
                  Preffixlabel: null,
                  icon: Icons.keyboard_arrow_right,
                ),
                const SizedBox(height: 8),
                FieldWithSpacingAndIcon(
                  title: 'Privacy Policy',
                  Preffixlabel: null,
                  icon: Icons.keyboard_arrow_right,
                ),
                const SizedBox(height: 8),
                FieldWithSpacingAndIcon(
                  title: 'Terms And Conditions',
                  Preffixlabel: null,
                  icon: Icons.keyboard_arrow_right,
                ),

                const SizedBox(height: 15),
                TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.white70),
                  ),
                  onPressed: () {
                    repo.signout().then((_) {
                      Get.toNamed('/login_page');
                    });
                  },
                  child: Center(
                    child: Text(
                      'Sign Out',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//************************************************************************************************************************************************************ */
class FieldWithSpacingAndIcon extends StatelessWidget {
  final String title;
  String? Preffixlabel;
  IconData icon;
  FieldWithSpacingAndIcon({
    super.key,
    required this.title,
    required this.Preffixlabel,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyMedium),
        Row(
          children: [
            Preffixlabel != null
                ? Text(
                    Preffixlabel!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                : SizedBox.shrink(),

            const SizedBox(width: 25),
            Icon(icon, color: Colors.white),
          ],
        ),
      ],
    );
  }
}

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key, required this.locationController});

  final LocationNotificController locationController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Location',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        Obx(
          () => Switch(
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Color(0xffDFE0F3),

            activeTrackColor: Colors.amber,
            value: locationController.currentswitchvalue.value,
            onChanged: locationController.toggleSwitch,
          ),
        ),
      ],
    );
  }
}

class PushNotificationsWidget extends StatelessWidget {
  const PushNotificationsWidget({super.key, required this.switchController});

  final SwitchController switchController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Push Notfication',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        Obx(
          () => Switch(
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Color(0xffDFE0F3),

            activeTrackColor: Colors.amber,
            value: switchController.currentswitchvalue.value,
            onChanged: switchController.toggleSwitch,
          ),
        ),
      ],
    );
  }
}
