import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketta/nav_botton_pages/Profile_page/Auth/Register_page.dart';


class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // Controllers for the input fields
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>(); // Key to manage the form's state
  bool _isObscure = true; // To toggle password visibility

  @override
  void dispose() {
    // Dispose controllers to avoid memory leaks
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size; // Get the size of the screen

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Marketta',
          style: GoogleFonts.ubuntu(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0XFF4CC3CF),
        elevation: 0,
        toolbarHeight: 125, // Custom height for the AppBar
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
      ),
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false, // Prevent resizing of the screen when the keyboard is visible
      body: AbsorbPointer(
        absorbing: false, // Set to true to disable touch interactions
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Choose layout based on screen size
            if (constraints.maxWidth > 600) {
              return _buildLargeScreen(size);
            } else {
              return _buildSmallScreen(size);
            }
          },
        ),
      ),
    );
  }

  /// Layout for large screens
  Widget _buildLargeScreen(Size size) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: RotatedBox(
            quarterTurns: 3,
            child: Lottie.asset(
              'assets/animation/bluewave.json',
              height: size.height * 0.3,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
        ),
        SizedBox(width: size.width * 0.06),
        Expanded(
          flex: 5,
          child: _buildMainBody(size),
        ),
      ],
    );
  }

  /// Layout for small screens
  Widget _buildSmallScreen(Size size) {
    return Center(
      child: _buildMainBody(size),
    );
  }

  /// Main content of the Login screen
  Widget _buildMainBody(Size size) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: size.width > 600 ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: [
          size.width > 600
              ? Container()
              : Lottie.asset(
                  'assets/animation/bluewave.json',
                  height: size.height * 0.2,
                  width: size.width,
                  fit: BoxFit.fill,
                ),
          SizedBox(
            height: size.height * 0.03,
          ),
          Text(
            'چوونەژوورەوە',
            style: kLoginTitleStyle(size), // Custom style for the login title
          ),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            height: size.height * 0.03,
          ),
          Form(
            key: _formKey,
            child: Column(
              children: [
                /// Username or Email Field
                TextFormField(
                  style: kTextFormFieldStyle(),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person, color: Color(0XFF4CC3CF)),
                    hintText: 'ناوی بەکارهێنەر یان ئیمەیڵ',
                    hintStyle: TextStyle(color: Colors.grey[500],fontFamily: 'schyler'),
                    enabledBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      borderSide: BorderSide(color: Color(0XFF4CC3CF)),
                    ),
                    filled: true,
                    fillColor: Colors.grey[200],
                  ),
                  controller: nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'تکایە ناوی بەکارهێنەر دابنێ';
                    } else if (value.length < 4) {
                      return 'بەلایەنی کەمەوە ٤ پیت دابنێ';
                    } else if (value.length > 13) {
                      return 'زۆرترین پیت13 پیتە';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),

                /// Password Field
                TextFormField(
                  style: kTextFormFieldStyle(),
                  controller: passwordController,
                  obscureText: _isObscure, // Toggle password visibility
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock_open, color: Color(0XFF4CC3CF)),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isObscure ? Icons.visibility : Icons.visibility_off,
                        color: Color(0XFF4CC3CF),
                      ),
                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure; // Toggle the visibility of the password
                        });
                      },
                    ),
                    hintText: 'وشەی نهێنی',
                    hintStyle: TextStyle(color: Colors.grey[500],fontFamily: 'schyler'),
                    enabledBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      borderSide: BorderSide(color: Color(0XFF4CC3CF)),
                    ),
                    filled: true,
                    fillColor: Colors.grey[200],
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'تکایە هەندێک دەق دابنێ';
                    } else if (value.length < 7) {
                      return 'بەلایەنی کەمەوە ٧ پیت دابنێ';
                    } else if (value.length > 13) {
                      return 'زۆرترین پیت13 پیتە';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),
                Text(
                  'Privacy Policy دروستکردنی ئەکاونت بەو مانایەیە کە تۆ باشیت لەگەڵ مەرجەکانی خزمەتگوزارییەکانمان و ئێمە ',
                  style: kLoginTermsAndPrivacyStyle(size), // Custom style for terms and privacy text
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),

                /// Login Button
                loginButton(),
                SizedBox(
                  height: size.height * 0.03,
                ),

                /// Navigate To Register Screen
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUpView()), // Navigate to the SignUpView
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: 'ئەکاونتت نییە؟',
                      style: kHaveAnAccountStyle(size), // Style for the text
                      children: [
                        TextSpan(
                          text: " ناوت تۆمار بکە",
                          style: kLoginOrSignUpTextStyle(size), // Style for the sign-up link
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Login Button Widget
  Widget loginButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(const Color(0XFF4CC3CF)), // Button background color
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25), // Rounded corners
            ),
          ),
        ),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Handle login action
            // Navigate to your home page or another screen
          }
        },
        child: const Text('چوونەژوورەوە', style: TextStyle(color: Colors.white, fontSize: 20.0,fontFamily: 'schyler')), // Button text
      ),
    );
  }
}

// Styles for text elements
TextStyle kLoginTitleStyle(Size size) => TextStyle(
  fontFamily: 'schyler',

  fontSize: 25,
  fontWeight: FontWeight.bold,
);

TextStyle kLoginSubtitleStyle(Size size) => TextStyle(
  fontFamily: 'schyler',
  fontSize: size.height * 0.030,
  color: Color(0XFF4CC3CF),
  
);

TextStyle kLoginTermsAndPrivacyStyle(Size size) => TextStyle(
  fontFamily: 'schyler',
  fontSize: 15,
  color: Colors.grey,
  height: 1.5,
);

TextStyle kHaveAnAccountStyle(Size size) => TextStyle(
  fontFamily: 'schyler',
  fontSize: size.height * 0.022,
  color: Colors.black,
);

TextStyle kLoginOrSignUpTextStyle(Size size) => TextStyle(
  fontFamily: 'schyler',
  fontSize: size.height * 0.022,
  color: Color(0XFF4CC3CF),
  fontWeight: FontWeight.w500,
);

TextStyle kTextFormFieldStyle() => GoogleFonts.ubuntu(
  color: Colors.black54,
  fontWeight: FontWeight.w500,
);
