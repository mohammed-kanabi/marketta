import 'dart:async';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Favorites_page/favorites_page.dart';
import 'package:marketta/nav_botton_pages/Profile_page/My_order.dart';
import 'package:marketta/nav_botton_pages/Profile_page/change_password.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Auth/login_page.dart';
import 'privacy_policy.dart';

// Main widget for profile detail screen
class ProfileDetail extends StatefulWidget {
  @override
  _ProfileDetailState createState() => _ProfileDetailState();
}

class _ProfileDetailState extends State<ProfileDetail> {
  // Variable to keep track of selected language
  String _selectedLanguage = 'ئینگلیزی'; // Default selected language

  // Variable to manage the display of delete confirmation dialog
  bool _showDeleteConfirmation = false; // Show or hide delete confirmation
  bool isLogged = false;
  String usernamee = "h";

  @override
  void initState() {
    super.initState();
    // Set a timer to delay navigation for 2 seconds, simulating a splash screen display
    Timer(
      const Duration(milliseconds: 0),
      () async {
        // Check if the user is logged in using SharedPreferences
        isLogged = await checkIfUserLogged();
        usernamee = await UserUserName();
        setState(
            () {}); // Call setState to rebuild the widget with the new username
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Background color of the screen
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                FutureBuilder<String>(
                  future: UserUserName(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return const Text('');
                    } else if (snapshot.hasData) {
                      return Center(
                        child: Text(
                          snapshot.data!,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    } else {
                      return const Text('');
                    }
                  },
                ),
                !isLogged
                    ? _buildProfileOption(
                        icon: Icons.lock_outline,
                        title: 'چوونەژوورەوە',
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const LoginView()));
                        },
                      )
                    : _buildProfileOption(
                        icon: Icons.lock_outline,
                        title: 'گۆڕینی وشەی نهێنی',
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ChangePasswordPage()));
                        },
                      ),
                if (isLogged)
                  _buildProfileOption(
                    icon: Icons.shopping_bag_outlined,
                    title: 'داواکاریەکانم',
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MyOrdersPage()));
                    },
                  ),
                if (isLogged)
                  _buildProfileOption(
                    icon: Icons.location_on_outlined,
                    title: 'شوێنەکانی گەیاندن',
                    onTap: () {
                      // Add navigation to Delivery Locations screen
                    },
                  ),
                if (isLogged)
                  _buildProfileOption(
                    icon: Icons.delete_outline,
                    title: 'سڕینەوەی ئەکاونت',
                    onTap: () {
                      setState(() {
                        _showDeleteConfirmation =
                            true; // Show the confirmation dialog
                      });
                    },
                  ),
                if (isLogged)
                  _buildProfileOption(
                    icon: Icons.favorite_border,
                    title: 'بەرهەمە دڵخوازەکانم',
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FavoritesPage()));
                    },
                  ),
                _buildProfileOption(
                  icon: Icons.language,
                  title: 'زمان بگۆڕە',
                  onTap: () {
                    _showLanguageBottomSheet(context);
                  },
                ),
                if (isLogged)
                  _buildProfileOption(
                      icon: Icons.logout,
                      title: 'چوونەدەرەوە',
                      onTap: () {
                        setState(() {
                          logout();
                        });
                      }),
                _buildProfileOption(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PrivacyPolicyScreen()));
                  },
                ),
              ],
            ),
          ),
          // Conditional rendering of delete confirmation dialog
          if (_showDeleteConfirmation) _buildDeleteConfirmationDialog(),
        ],
      ),
    );
  }

  Future<bool> checkIfUserLogged() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Retrieve the login status, defaulting to false if not found
    return prefs.getBool('isLoggedIn') ?? false;
  }

  Future<String> UserUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Retrieve the login status, defaulting to false if not found
    return prefs.getString('username') ?? "";
  }

  Future<int> User_idd() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Retrieve the login status, defaulting to false if not found
    return prefs.getInt('id') ?? 0;
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove("username");
    prefs.remove("isLoggedIn");
    prefs.remove("id");

    isLogged = false;
    usernamee = "";
    setState(() {});
  }

  // Widget to build each profile option with an icon and title
  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0), // Increased padding
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0), // Increased border radius
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8.0,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 12.0), // Increased padding inside ListTile
          leading: CircleAvatar(
            backgroundColor: const Color(
                0xFF4CC3CF), // Updated background color for the icon
            radius: 30.0, // Increased size of the CircleAvatar
            child: Icon(icon,
                color: Colors.white, size: 28.0), // Increased icon size
          ),
          title: Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18.0, // Increased text size
                color: Colors.black87,
                fontFamily: 'schyler'),
          ),
          trailing: const Icon(Icons.arrow_forward_ios,
              size: 20,
              color: Colors.grey), // Increased size of the trailing icon
          onTap: onTap,
        ),
      ),
    );
  }

  // Widget to build the delete confirmation dialog
  Widget _buildDeleteConfirmationDialog() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.symmetric(horizontal: 40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8.0,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'دەتەوێت ئەکاونتەکەت بسڕیتەوە؟',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontFamily: 'schyler'),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _showDeleteConfirmation =
                          false; // Hide the confirmation dialog
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Button color
                  ),
                  child: const Text('نەخێر',
                      style: TextStyle(
                          color: Colors.white, fontFamily: 'schyler')),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Handle account deletion here
                    print('ئەکاونتەکە سڕایەوە');
                    setState(() {
                      _showDeleteConfirmation =
                          false; // Hide the confirmation dialog
                    });

                    // Navigate to login page after account deletion
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginView()),
                      (route) => false, // Remove all previous routes
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // Button color
                  ),
                  child:
                      const Text('بەڵێ', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Function to show a bottom sheet for language selection
  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'زمانێک هەڵبژێرە',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.0,
                    fontFamily: 'schyler'),
              ),
              const SizedBox(height: 20),
              _buildLanguageOption('ئینگلیزی'),
              _buildLanguageOption('کوردی'),
              _buildLanguageOption('عەڕەبی'),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the bottom sheet
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, // Button color
                    ),
                    child: const Text('داخستن',
                        style: TextStyle(
                            color: Colors.white, fontFamily: 'schyler')),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Add your apply logic here
                      // For example, save the selected language or update the UI
                      print(':زمانی هەڵبژێردراو$_selectedLanguage');
                      Navigator.pop(context); // Close the bottom sheet
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green, // Button color
                    ),
                    child: const Text('جێبەجێکردن',
                        style: TextStyle(
                            color: Colors.white, fontFamily: 'schyler')),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // Widget to build each language option in the bottom sheet
  Widget _buildLanguageOption(String language) {
    return RadioListTile<String>(
      title: Text(
        language,
        style: const TextStyle(fontFamily: 'schyler'),
      ),
      value: language,
      groupValue: _selectedLanguage,
      onChanged: (String? value) {
        setState(() {
          _selectedLanguage = value!;
        });
      },
    );
  }
}
