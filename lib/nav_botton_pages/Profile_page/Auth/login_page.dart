import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marketta/navigation%20_bar_style/Final_view.dart';
import 'package:marketta/utils/consts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:marketta/nav_botton_pages/Profile_page/Auth/Register_page.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _isObscure = true; // Toggle password visibility
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus(); // Check if user is already logged in
  }

  @override
  void dispose() {
    nameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool loggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (loggedIn) {
      // If logged in, navigate to the home screen or any desired screen
      // Navigator.pushReplacementNamed(context, '/home');
    }
  }

  Future<void> _loginUser(String username, String password) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Prepare login data
    var url = Uri.parse('${AppConsts.AppURL}login.php');
    var response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        'username_or_email': username,
        'password': password,
      }),
    );

    var responseBody = jsonDecode(response.body);

    if (responseBody['status'] == 'success') {
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('username', responseBody['user']['name']);
      await prefs.setInt('id', responseBody['user']['id']);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${responseBody['message']}')),
      );
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const FinalView()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${responseBody['message']}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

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
        toolbarHeight: 125,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: Colors.white,
      body: AbsorbPointer(
        absorbing: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? _buildLargeScreen(size)
                : _buildSmallScreen(size);
          },
        ),
      ),
    );
  }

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

  Widget _buildSmallScreen(Size size) {
    return Center(
      child: _buildMainBody(size),
    );
  }

  Widget _buildMainBody(Size size) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: size.width > 600
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          size.width > 600
              ? Container()
              : Lottie.asset(
                  'assets/animation/bluewave.json',
                  height: size.height * 0.2,
                  width: size.width,
                  fit: BoxFit.fill,
                ),
          SizedBox(height: size.height * 0.03),
          Text(
            'چوونەژوورەوە',
            style: kLoginTitleStyle(size),
          ),
          SizedBox(height: size.height * 0.03),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  style: kTextFormFieldStyle(),
                  controller: nameController,
                  decoration: InputDecoration(
                    prefixIcon:
                        const Icon(Icons.person, color: Color(0XFF4CC3CF)),
                    hintText: 'ناوی بەکارهێنەر یان ئیمەیڵ',
                    hintStyle: TextStyle(
                        color: Colors.grey[500], fontFamily: 'schyler'),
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
                      return 'تکایە ناوی بەکارهێنەر دابنێ';
                    } else if (value.length < 4) {
                      return 'بەلایەنی کەمەوە ٤ پیت دابنێ';
                    } else if (value.length > 130) {
                      return 'زۆرترین پیت 13 پیتە';
                    }
                    return null;
                  },
                ),
                SizedBox(height: size.height * 0.02),
                TextFormField(
                  style: kTextFormFieldStyle(),
                  controller: passwordController,
                  obscureText: _isObscure,
                  decoration: InputDecoration(
                    prefixIcon:
                        const Icon(Icons.lock_open, color: Color(0XFF4CC3CF)),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isObscure ? Icons.visibility : Icons.visibility_off,
                        color: const Color(0XFF4CC3CF),
                      ),
                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure;
                        });
                      },
                    ),
                    hintText: 'وشەی نهێنی',
                    hintStyle: TextStyle(
                        color: Colors.grey[500], fontFamily: 'schyler'),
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
                      return 'زۆرترین پیت 13 پیتە';
                    }
                    return null;
                  },
                ),
                SizedBox(height: size.height * 0.02),
                Text(
                  'Privacy Policy دروستکردنی ئەکاونت بەو مانایەیە کە تۆ باشیت لەگەڵ مەرجەکانی خزمەتگوزارییەکانمان و ئێمە ',
                  style: kLoginTermsAndPrivacyStyle(size),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: size.height * 0.02),
                loginButton(),
                SizedBox(height: size.height * 0.03),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SignUpView()),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: 'ئەکاونتت نییە؟',
                      style: kHaveAnAccountStyle(size),
                      children: [
                        TextSpan(
                          text: " ناوت تۆمار بکە",
                          style: kLoginOrSignUpTextStyle(size),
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

  Widget loginButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(const Color(0XFF4CC3CF)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _loginUser(nameController.text, passwordController.text);
          }
        },
        child: const Text('چوونەژوورەوە',
            style: TextStyle(
                color: Colors.white, fontSize: 20.0, fontFamily: 'schyler')),
      ),
    );
  }
}

TextStyle kLoginTitleStyle(Size size) => const TextStyle(
      fontFamily: 'schyler',
      fontSize: 25,
      fontWeight: FontWeight.bold,
    );

TextStyle kLoginTermsAndPrivacyStyle(Size size) => const TextStyle(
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
      color: const Color(0XFF4CC3CF),
      fontWeight: FontWeight.w500,
    );

TextStyle kTextFormFieldStyle() => GoogleFonts.ubuntu(
      color: Colors.black54,
      fontWeight: FontWeight.w500,
    );
