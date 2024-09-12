import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:iconly/iconly.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({Key? key}) : super(key: key);

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  // Controllers for text fields
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController shopNameController = TextEditingController();
  TextEditingController shopTypeController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController townController = TextEditingController();
  TextEditingController streetController = TextEditingController();

  String? selectedCity;
  String? selectedTown;

  final _formKey = GlobalKey<FormState>();
  bool _isObscure = true; // For toggling password visibility
  bool _acceptTerms = false; // For accepting terms and conditions

  @override
  void dispose() {
    // Dispose of controllers to avoid memory leaks
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    ageController.dispose();
    shopNameController.dispose();
    shopTypeController.dispose();
    cityController.dispose();
    townController.dispose();
    streetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var theme = Theme.of(context);

    return GestureDetector(
      // Dismiss the keyboard when tapping outside text fields
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text(
            'Marketta',
            style: GoogleFonts.roboto(
                fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Color(0XFF4CC3CF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.0)),
          ),
          elevation: 0,
          toolbarHeight: 100, // Adjust height as needed
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            // Different layout for large and small screens
            if (constraints.maxWidth > 600) {
              return _buildLargeScreen(size, theme);
            } else {
              return _buildSmallScreen(size, theme);
            }
          },
        ),
      ),
    );
  }

  /// For large screens, display Lottie animation alongside form
  Widget _buildLargeScreen(Size size, ThemeData theme) {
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
          child: _buildMainBody(size, theme),
        ),
      ],
    );
  }

  /// For small screens, center the form
  Widget _buildSmallScreen(Size size, ThemeData theme) {
    return Center(
      child: _buildMainBody(size, theme),
    );
  }

  /// Main Body of the SignUpView
  Widget _buildMainBody(Size size, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment:
          size.width > 600 ? MainAxisAlignment.center : MainAxisAlignment.start,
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'ناوت تۆمار بکە',
            style: kLoginTitleStyle(size), // Custom style for title
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'دروستکردنی ئەکاونت',
            style: kLoginSubtitleStyle(size), // Custom style for subtitle
          ),
        ),
        SizedBox(height: size.height * 0.03),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _buildTextFormField(
                          controller: nameController,
                          icon: IconlyBold.profile,
                          hintText: 'ناوی بەکارهێنەر',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'تکایە ناوی بەکارهێنەر دابنێ';
                            } else if (value.length < 4) {
                              return 'بەلایەنی کەمەوە ٤ پیت دابنێ';
                            } else if (value.length > 13) {
                              return 'زۆرترین پیت١٣ یە';
                            }
                            return null;
                          },
                        ),
                        _buildTextFormField(
                          controller: emailController,
                          icon: FeatherIcons.mail,
                          hintText: 'ئیمێڵ',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'تکایە ئیمەیڵ دابنێ';
                            } else if (!value.endsWith('@gmail.com')) {
                              return 'Please enter a valid Gmail address';
                            }
                            return null;
                          },
                        ),
                        _buildTextFormField(
                          controller: passwordController,
                          icon: Icons.lock_open,
                          hintText: ' وشەی نهێنی',
                          obscureText: _isObscure,
                          suffixIcon: IconButton(
                            icon: Icon(
                              color: Color(0XFF4CC3CF),
                              _isObscure
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                _isObscure = !_isObscure;
                              });
                            },
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return ' وشەی نهێنی داخل بکە';
                            } else if (value.length < 7) {
                              return 'بەلایەنی کەمەوە ۸ پیت دابنێ';
                            } else if (value.length > 13) {
                              return 'زۆرترین پیت١٣ یە';
                            }
                            return null;
                          },
                        ),
                        _buildTextFormField(
                          controller: phoneController,
                          icon: FeatherIcons.phone,
                          hintText: 'ژمارەی تەلەفۆن',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'تکایە ژمارەی تەلەفۆن داخڵ بکە';
                            } else if (value.length < 10) {
                              return 'ژمارەی تەلەفۆن دەبێت بەلایەنی کەمەوە ١٠ ژمارە بێت';
                            }
                            return null;
                          },
                        ),
                        _buildTextFormField(
                          controller: ageController,
                          icon: Icons.calendar_month_outlined,
                          hintText: 'تەمەن',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'تکایە تەمەن بنووسە';
                            } else if (int.tryParse(value) == null) {
                              return 'تکایە تەمەنێکی دروست بنووسە';
                            }
                            return null;
                          },
                        ),
                        _buildTextFormField(
                          controller: shopNameController,
                          icon: Icons.store_outlined,
                          hintText: 'ناوی دوکان',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'تکایە ناوی دوکانەکە بنووسە';
                            }
                            return null;
                          },
                        ),
                        _buildTextFormField(
                          controller: shopTypeController,
                          icon: Icons.category_outlined,
                          hintText: 'جۆری دوکان',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'تکایە جۆری دوکانەکە بنووسە';
                            }
                            return null;
                          },
                        ),
                        _buildDropdownFormField(
                          value: selectedCity,
                          items: [
                            'دهۆک',
                            'هەولێر',
                            'سلێمانی'
                          ], // Add your city options here
                          hint: 'شارێک هەڵبژێرە',
                          onChanged: (value) {
                            setState(() {
                              selectedCity = value;
                            });
                          },
                        ),
                        _buildDropdownFormField(
                          value: selectedTown,
                          items: [
                            'ڕێزان',
                            'بارزان',
                             'سۆلاڤ'
                          ], // Add your town options here
                          hint: 'شارۆچکە هەڵبژێرە',
                          onChanged: (value) {
                            setState(() {
                              selectedTown = value;
                            });
                          },
                        ),
                        _buildTextFormField(
                          controller: streetController,
                          icon: Icons.streetview_outlined,
                          hintText: 'شەقام',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'تکایە ناوی شەقام بنووسە';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Checkbox(
                              value: _acceptTerms,
                              onChanged: (bool? value) {
                                setState(() {
                                  _acceptTerms = value ?? false;
                                });
                              },
                            ),
                            Expanded(
                              child: Text(
                                'مەرج و ڕێساکان قبوڵ دەکەم',
                                style: TextStyle(fontFamily: 'schyler'),
                                
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: Color(0XFF4CC3CF),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              if (_formKey.currentState?.validate() ?? false) {
                                // Perform sign up action
                              }
                            },
                            child: Text(
                              'ناوت تۆمار بکە',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: 'schyler'
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'پێشتر ئەکاونتت هەبووە؟',style: TextStyle(fontFamily: 'schyler'),
                              
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const LoginView()),
                                );
                              },
                              child: Text(
                                'چوونەژوورەوە',
                                style: TextStyle(
                                  color: Color(0XFF4CC3CF),
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'schyler'
                                ),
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
          ),
        ),
      ],
    );
  }

  /// Builds a text form field with an optional suffix icon
  Widget _buildTextFormField({
    required TextEditingController controller,
    required IconData icon,
    required String hintText,
    bool obscureText = false,
    Widget? suffixIcon,
    FormFieldValidator<String>? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Color(0XFF4CC3CF)),
          hintText: hintText,
          hintStyle: TextStyle(fontFamily: 'schyler'),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        validator: validator,
      ),
    );
  }

  /// Builds a dropdown form field
  Widget _buildDropdownFormField({
    required String? value,
    required List<String> items,
    required String hint,
    required void Function(String?) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          prefixIcon:
              Icon(Icons.location_city_outlined, color: Color(0XFF4CC3CF)),
          hintText: hint,
          hintStyle: TextStyle(fontFamily: 'schyler'),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
