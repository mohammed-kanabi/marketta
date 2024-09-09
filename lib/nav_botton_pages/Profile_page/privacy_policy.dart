import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Marketta', // Title of the app shown in the app switcher
      theme: ThemeData(
        primarySwatch: Colors.blue, // Primary color of the app
      ),
      home: PrivacyPolicyScreen(), // Set the home screen of the app
    );
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Privacy Policy', // Title text of the AppBar
            style: TextStyle(color: Colors.white), // Text color in the AppBar
          ),
        ),
        backgroundColor: Color(0XFF4CC3CF), // Custom color for the AppBar background
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20), // Bottom corners of the AppBar are rounded
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding around the body content
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Align items to start of the column
            children: <Widget>[
              Text(
                'Privacy Policy',
                style: Theme.of(context).textTheme.headlineSmall, // Use the theme's headline style
                textAlign: TextAlign.center, // Center the title text
              ),
              SizedBox(height: 16.0), // Spacing between title and subtitle
              Text(
                'Last Updated: [Date]',
                style: Theme.of(context).textTheme.titleMedium, // Use the theme's title style
                textAlign: TextAlign.center, // Center the subtitle text
              ),
              SizedBox(height: 24.0), // Spacing before the main content
              Text(
                '1. Introduction\n\n'
                'Welcome to Marketta ("we", "us", "our"). We value your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, and share information about you when you use our mobile application ("App").\n\n'
                '2. Information We Collect\n\n'
                'We collect the following types of information:\n'
                '- Personal Information: When you register or make a purchase, we may collect personal details such as your name, email address, phone number, and shipping address.\n'
                '- Transaction Data: Information related to your purchases, including payment information and order details.\n'
                '- Usage Data: Details of how you use our App, such as the features you access and the time spent using the App.\n'
                '- Device Information: Information about your device, including its operating system, device identifier, and IP address.\n\n'
                '3. How We Use Your Information\n\n'
                'We use the information we collect for the following purposes:\n'
                '- To Provide Services: To process transactions, manage your orders, and deliver services.\n'
                '- To Improve Our App: To analyze usage data and enhance the functionality and user experience of our App.\n'
                '- To Communicate With You: To send you updates, promotional materials, and respond to your inquiries.\n'
                '- To Ensure Security: To protect against fraud and ensure the security of our App.\n\n'
                '4. Sharing Your Information\n\n'
                'We do not sell or trade your personal information. However, we may share your information with:\n'
                '- Service Providers: Third parties who assist us in operating our App, processing payments, or providing customer support.\n'
                '- Legal Requirements: If required by law or to protect our rights and safety.\n\n'
                '5. Your Privacy Rights\n\n'
                'Depending on your location, you may have certain rights regarding your personal data, including:\n'
                '- Access: Request a copy of the information we hold about you.\n'
                '- Correction: Request that we update or correct inaccurate or incomplete information.\n'
                '- Deletion: Request that we delete your personal information, subject to certain exceptions.\n'
                '- Objection: Object to the processing of your personal information in certain circumstances.\n'
                'To exercise these rights, please contact us at [support email].\n\n'
                '6. Data Security\n\n'
                'We implement appropriate technical and organizational measures to protect your personal data from unauthorized access, alteration, disclosure, or destruction. However, please note that no method of transmission over the internet or electronic storage is completely secure.\n\n'
                '7. Data Retention\n\n'
                'We retain your personal data only for as long as necessary to fulfill the purposes outlined in this Privacy Policy or as required by law.\n\n'
                '8. Changes to This Privacy Policy\n\n'
                'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the updated policy on this page. Your continued use of the App after any changes constitutes your acceptance of the new Privacy Policy.\n\n'
                '9. Contact Us\n\n'
                'If you have any questions or concerns about this Privacy Policy or our data practices, please contact us at:\n'
                '- Email: [support email]\n'
                '- Address: [Company Address]\n\n'
                '10. Third-Party Links\n\n'
                'Our App may contain links to third-party websites or services. We are not responsible for the privacy practices of these third parties. We encourage you to review the privacy policies of any third-party websites you visit.',
                style: Theme.of(context).textTheme.bodyMedium, // Use the theme's body style
                textAlign: TextAlign.justify, // Justify the body text
              ),
              SizedBox(height: 24.0), // Spacing before the button
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Close the screen and return to the previous screen
                },
                child: Text('Close'), // Button text
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Button background color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // Rounded corners for the button
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
