import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Favorites_page/favorites_page.dart';
import 'package:marketta/nav_botton_pages/Profile_page/My_order.dart';
import 'package:marketta/nav_botton_pages/Profile_page/change_password.dart';


import 'Auth/login_page.dart';
import 'privacy_policy.dart';

// Main widget for profile detail screen
class ProfileDetail extends StatefulWidget {
  @override
  _ProfileDetailState createState() => _ProfileDetailState();
}

class _ProfileDetailState extends State<ProfileDetail> {
  // Variable to keep track of selected language
  String _selectedLanguage = 'English'; // Default selected language

  // Variable to manage the display of delete confirmation dialog
  bool _showDeleteConfirmation = false; // Show or hide delete confirmation

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Background color of the screen
      body: Stack(
        children: [
          // Main content of the screen
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                _buildProfileOption(
                  icon: Icons.lock_outline,
                  title: 'Login',
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => LoginView()));
                  },
                ),
                _buildProfileOption(
                  icon: Icons.lock_outline,
                  title: 'Change Password',
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ChangePasswordPage()));
                  },
                ),
                _buildProfileOption(
                  icon: Icons.shopping_bag_outlined,
                  title: 'My Orders',
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MyOrdersPage()));
                  },
                ),
                _buildProfileOption(
                  icon: Icons.location_on_outlined,
                  title: 'Delivery Locations',
                  onTap: () {
                    // Add navigation to Delivery Locations screen
                  },
                ),
                _buildProfileOption(
                  icon: Icons.delete_outline,
                  title: 'Delete Account',
                  onTap: () {
                    setState(() {
                      _showDeleteConfirmation = true; // Show the confirmation dialog
                    });
                  },
                ),
                _buildProfileOption(
                  icon: Icons.favorite_border,
                  title: 'My Favourites',
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => FavoritesPage()));
                  },
                ),
                _buildProfileOption(
                  icon: Icons.language,
                  title: 'Change Language',
                  onTap: () {
                    _showLanguageBottomSheet(context);
                  },
                ),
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
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8.0,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 12.0), // Increased padding inside ListTile
          leading: CircleAvatar(
            backgroundColor: Color(0xFF4CC3CF), // Updated background color for the icon
            radius: 30.0, // Increased size of the CircleAvatar
            child: Icon(icon, color: Colors.white, size: 28.0), // Increased icon size
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18.0, // Increased text size
              color: Colors.black87,
            ),
          ),
          trailing: Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey), // Increased size of the trailing icon
          onTap: onTap,
        ),
      ),
    );
  }

  // Widget to build the delete confirmation dialog
  Widget _buildDeleteConfirmationDialog() {
    return Center(
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.symmetric(horizontal: 40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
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
            Text(
              'Do you want to delete your account?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _showDeleteConfirmation = false; // Hide the confirmation dialog
                    });
                  },
                  child: Text('No', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Button color
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Handle account deletion here
                    print('Account deleted');
                    setState(() {
                      _showDeleteConfirmation = false; // Hide the confirmation dialog
                    });

                    // Navigate to login page after account deletion
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginView()),
                      (route) => false, // Remove all previous routes
                    );
                  },
                  child: Text('Yes', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // Button color
                  ),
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
              Text(
                'Select Language',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0,
                ),
              ),
              SizedBox(height: 20),
              _buildLanguageOption('English'),
              _buildLanguageOption('Spanish'),
              _buildLanguageOption('French'),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the bottom sheet
                    },
                    child: Text('Close', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, // Button color
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Add your apply logic here
                      // For example, save the selected language or update the UI
                      print('Selected Language: $_selectedLanguage');
                      Navigator.pop(context); // Close the bottom sheet
                    },
                    child: Text('Apply', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green, // Button color
                    ),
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
      title: Text(language),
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
