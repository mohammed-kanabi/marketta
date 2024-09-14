import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:iconly/iconly.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:marketta/utils/consts.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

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
  TextEditingController streetController = TextEditingController();

  String? selectedCity;
  String? selectedTown;

  final _formKey = GlobalKey<FormState>();
  bool _isObscure = true; // For toggling password visibility
  bool _acceptTerms = false; // For accepting terms and conditions

  // Function to register user
  Future<void> _registerUser() async {
    if (_formKey.currentState?.validate() ?? false) {
      var url = Uri.parse(
          '${AppConsts.AppURL}register.php'); // Replace with your server URL
      var response = await http.post(url, body: {
        'name': nameController.text,
        'email': emailController.text,
        'password': passwordController.text,
        'phone': phoneController.text,
        'age': ageController.text,
        'shop_name': shopNameController.text,
        'shop_type': shopTypeController.text,
        'city': selectedCity,
        'town': selectedTown,
        'street': streetController.text,
      });

      var responseBody = jsonDecode(response.body);
      if (responseBody['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Registration successful!')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${responseBody['message']}')));
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    ageController.dispose();
    shopNameController.dispose();
    shopTypeController.dispose();
    streetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return GestureDetector(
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
          backgroundColor: const Color(0XFF4CC3CF),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.0)),
          ),
          elevation: 0,
          toolbarHeight: 100,
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return _buildSmallScreen(size);
          },
        ),
      ),
    );
  }

  Widget _buildSmallScreen(Size size) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Lottie.asset('assets/animation/bluewave.json',
                  height: size.height * 0.2,
                  width: size.width,
                  fit: BoxFit.fill),
              SizedBox(height: size.height * 0.03),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildTextFormField(
                        controller: nameController,
                        icon: IconlyBold.profile,
                        hintText: 'Name',
                        validator: _validateName),
                    _buildTextFormField(
                        controller: emailController,
                        icon: FeatherIcons.mail,
                        hintText: 'Email',
                        validator: _validateEmail),
                    _buildTextFormField(
                      controller: passwordController,
                      icon: Icons.lock_open,
                      hintText: 'Password',
                      obscureText: _isObscure,
                      suffixIcon: IconButton(
                        icon: Icon(_isObscure
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () =>
                            setState(() => _isObscure = !_isObscure),
                      ),
                      validator: _validatePassword,
                    ),
                    _buildTextFormField(
                        controller: phoneController,
                        icon: FeatherIcons.phone,
                        hintText: 'Phone',
                        validator: _validatePhone),
                    _buildTextFormField(
                        controller: ageController,
                        icon: Icons.calendar_month_outlined,
                        hintText: 'Age',
                        validator: _validateAge),
                    _buildTextFormField(
                        controller: shopNameController,
                        icon: Icons.store_outlined,
                        hintText: 'Shop Name'),
                    _buildTextFormField(
                        controller: shopTypeController,
                        icon: Icons.category_outlined,
                        hintText: 'Shop Type'),
                    _buildDropdownFormField(
                        value: selectedCity,
                        items: ['Duhok', 'Erbil', 'Sulaymaniyah'],
                        hint: 'Select City',
                        onChanged: (value) =>
                            setState(() => selectedCity = value)),
                    _buildDropdownFormField(
                        value: selectedTown,
                        items: ['Rezan', 'Barzan', 'Solav'],
                        hint: 'Select Town',
                        onChanged: (value) =>
                            setState(() => selectedTown = value)),
                    _buildTextFormField(
                        controller: streetController,
                        icon: Icons.streetview_outlined,
                        hintText: 'Street'),
                    Row(
                      children: [
                        Checkbox(
                            value: _acceptTerms,
                            onChanged: (value) =>
                                setState(() => _acceptTerms = value ?? false)),
                        const Expanded(
                            child: Text('I accept terms and conditions')),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: const Color(0XFF4CC3CF)),
                        onPressed: _acceptTerms ? _registerUser : null,
                        child: const Text('Register'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your name';
    if (value.length < 4) return 'Name should be at least 4 characters';
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your email';
    if (!value.contains('@')) return 'Please enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a password';
    if (value.length < 6) return 'Password should be at least 6 characters';
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your phone number';
    if (value.length < 10) return 'Phone number should be at least 10 digits';
    return null;
  }

  String? _validateAge(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your age';
    if (int.tryParse(value) == null) return 'Please enter a valid age';
    return null;
  }

  Widget _buildTextFormField(
      {required TextEditingController controller,
      required IconData icon,
      required String hintText,
      bool obscureText = false,
      Widget? suffixIcon,
      String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          hintText: hintText,
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildDropdownFormField(
      {required String? value,
      required List<String> items,
      required String hint,
      required void Function(String?) onChanged}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.location_city_outlined),
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
        items: items
            .map((String item) =>
                DropdownMenuItem<String>(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
