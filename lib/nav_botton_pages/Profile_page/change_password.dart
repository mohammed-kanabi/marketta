import 'package:flutter/material.dart';

class ChangePasswordPage extends StatefulWidget {
  @override
  _ChangePasswordPageState createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  bool isPasswordValid = true; // Initially, the password is considered valid

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.0), // Adjust the height of the AppBar
        child: AppBar(
          title: Text(
            'گۆڕینی وشەی نهێنی',
            style: TextStyle(color: Colors.white, fontFamily: 'schyler'),
          ),
          centerTitle: true,
          elevation: 0, // Remove shadow from AppBar
          backgroundColor: Color(0XFF4CC3CF),
          toolbarHeight: 100, // Set the height of the AppBar
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20.0), // Add border radius at the bottom
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white), // Back button
            onPressed: () {
              Navigator.pop(context); // Navigate back to previous screen
            },
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TextField for old password
            TextField(
              controller: oldPasswordController,
              obscureText: true, // Hide the text input
              decoration: InputDecoration(
                labelText: 'وشەی نهێنی کۆن داخڵ بکە',
                labelStyle: TextStyle(color: Colors.grey[500],fontFamily: 'schyler'),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(25.0), // Add border radius
                  borderSide: BorderSide(
                    color: Color(0XFF4CC3CF), // Border color
                    width: 1.0, // Border width
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide(
                    color: Color(0XFF4CC3CF), // Border color when enabled
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(25.0), // Add border radius
                  borderSide: BorderSide(
                    color: Color(0XFF4CC3CF), // Border color when focused
                    width: 2.0, // Border width when focused
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.0),
            // TextField for new password
            TextField(
              controller: newPasswordController,
              obscureText: true, // Hide the text input
              decoration: InputDecoration(
                labelText: 'وشەی نهێنی نوێ داخڵ بکە',
                labelStyle: TextStyle(color: Colors.grey[500],fontFamily: 'schyler'),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(25.0), // Add border radius
                  borderSide: BorderSide(
                    color: isPasswordValid
                        ? Color(0XFF4CC3CF)
                        : Colors.red, // Border color based on validation
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide(
                    color: isPasswordValid
                        ? Color(0XFF4CC3CF)
                        : Colors.red, // Border color when enabled
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(25.0), // Add border radius
                  borderSide: BorderSide(
                    color: isPasswordValid
                        ? Color(0XFF4CC3CF)
                        : Colors.red, // Border color when focused
                    width: 2.0, // Border width when focused
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.0),
            // Button to submit new password
            ElevatedButton(
              onPressed: () {
                String newPassword = newPasswordController.text;

                setState(() {
                  // Validate password: must be at least 8 characters with letters and numbers
                  isPasswordValid = _validatePassword(newPassword);
                });

                if (isPasswordValid) {
                  // Password is valid, proceed with submission
                  print(':وشەی نهێنی دروستە $newPassword');
                  // Implement your logic to change the password
                } else {
                  // Password is not valid, show message or print error
                  print(
                      'پێویستە لانیکەم ٨ پیت بە پیت و ژمارە دابنێیت.');
                }
              },
              child: Text(
                'ناردنی وشەی نهێنی نوێ',
                style: TextStyle(color: Colors.white,fontFamily: 'schyler'),
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                backgroundColor: Color(0XFF4CC3CF), // Button background color
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(12.0), // Add border radius
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to validate password
  bool _validatePassword(String password) {
    // Check if the password is at least 8 characters long and contains both letters and numbers
    final hasLetters = password.contains(RegExp(r'[A-Za-z]'));
    final hasNumbers = password.contains(RegExp(r'[0-9]'));
    final isValidLength = password.length >= 8;

    return hasLetters && hasNumbers && isValidLength;
  }
}
