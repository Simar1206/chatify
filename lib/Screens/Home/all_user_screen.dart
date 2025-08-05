import 'package:chatify/Screens/Home/chatroompage.dart';
import 'package:chatify/themes/const_colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AllUserScreen extends StatefulWidget {
  const AllUserScreen({super.key});

  @override
  State<AllUserScreen> createState() => _AllUserScreenState();
}

class _AllUserScreenState extends State<AllUserScreen> {
  //* create instance of current User
  final _currentUser = FirebaseAuth.instance.currentUser;
  bool isCurrentUser = false;

  final SearchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox.shrink(),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.camera_alt_outlined),
            color: Colors.white,
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.menu),
            color: Colors.white,
          ),
        ],
        backgroundColor: ConstColors.PrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        elevation: 10,
        title: Text(
          'Admin View',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10),
            child: TextField(
              style: Theme.of(context).textTheme.bodyLarge,
              onChanged: (value) {
                setState(() {});
              },
              controller: SearchController,
              decoration: InputDecoration(
                hintStyle: Theme.of(context).textTheme.bodyLarge,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                filled: true,
                fillColor: ConstColors.SecondaryColor,
                hintText: 'Search',
                prefixIcon: Icon(Icons.search, color: Colors.white),
              ),
            ),
          ),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('Users')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Text('${snapshot.hasError}');
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(
                    child: Text(
                      'No Users Found',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    try {
                      final Userdata =
                          snapshot.data!.docs[index].data()
                              as Map<String, dynamic>;
                      final User_name =
                          Userdata['User_name'].toString() ?? 'N/A';
                      final User_email =
                          Userdata['User_email'].toString() ?? 'N/A';

                      if (_currentUser?.email == User_email) {
                        return const SizedBox.shrink(); // returns an empty invisible widget
                      }

                      final created_at =
                          Userdata['created_at'] as Timestamp? ?? 'N/A';

                      Timestamp? CreatedAt = created_at as Timestamp?;

                      String finaldate = CreatedAt != null
                          ? DateFormat('d/MM/yyyy').format(CreatedAt.toDate())
                          : 'N/A';

                      print('${User_name}\n');
                      print('${User_email}\n');

                      if (SearchController.text.isNotEmpty &&
                          !User_name.toLowerCase().contains(
                            SearchController.text.toLowerCase(),
                          ) &&
                          !User_email.toLowerCase().contains(
                            SearchController.text.toLowerCase(),
                          )) {
                        return const SizedBox.shrink();
                      }

                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Chatroompage(
                                  reciever_email: User_email,
                                  reciever_name: User_name,
                                ),
                              ),
                            );
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(15),
                            ),
                            color: ConstColors.SecondaryColor,
                            elevation: 5,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 8,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Name: $User_name  ',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    'Email:  $User_email ',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    'Created At:  $finaldate ',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    } catch (e) {
                      throw Exception(e);
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
