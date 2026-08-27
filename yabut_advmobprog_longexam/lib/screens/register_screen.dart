import '../constants.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_inkwell_button.dart';
import '../widgets/custom_textformfield.dart';
import '../widgets/custom_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController mobilenumController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;

  // Logic for Password Restriction (Requirement 2)
  String? passwordValidator(String? value) {
    // Regex: At least 8 characters, 1 uppercase letter, and 1 special character
    RegExp regex = RegExp(r'^(?=.*?[A-Z])(?=.*?[!@#\$&*~]).{8,}$');
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!regex.hasMatch(value)) {
      return 'Invalid password format';
    }
    return null;
  }

  void register() {
  if (firstnameController.text.isEmpty ||
      lastnameController.text.isEmpty ||
      mobilenumController.text.isEmpty ||
      usernameController.text.isEmpty ||
      passwordController.text.isEmpty ||
      confirmpasswordController.text.isEmpty) {
    customDialog(context, title: "Registration Error", content: "All fields are required to continue.");
    return;
  }

  if (mobilenumController.text.length != 11) {
    customDialog(context, title: "Registration Error", content: "The mobile number must be 11 digit.");
    return;
  }

  RegExp passwordRegex = RegExp(r'^(?=.*?[A-Z])(?=.*?[!@#\$&*~]).{8,}$');
  if (!passwordRegex.hasMatch(passwordController.text)) {
    customDialog(
      context,
      title: "Registration Error",
      content: "Please ensure your password meets the requirements: 8 characters, at least one uppercase, and at least one special character.",
    );
    return;
  }

  if (passwordController.text != confirmpasswordController.text) {
    customDialog(context, title: "Registration Error", content: "Passwords do not match.");
    return;
  }

  String fullName = "${firstnameController.text} ${lastnameController.text}";

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text("Registration Successful"),
        content: Text("Account created for $fullName! Please login to continue."),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: FB_DARK_PRIMARY),
            child: const Text("Go to Login", style: TextStyle(color: Colors.white)),
            onPressed: () {
              Navigator.of(context).pop(); 
              // Passing the dynamic name to the Login Screen
              Navigator.pushReplacementNamed(context, '/login', arguments: fullName);
            },
          ),
        ],
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(25.w, 40.h, 25.w, 20.h),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 20.h),
                CustomFont(
                  text: 'Register Here', 
                  fontSize: 40.sp, 
                  fontWeight: FontWeight.bold, 
                  color: FB_DARK_PRIMARY
                ),
                SizedBox(height: 25.h),
                
                CustomTextFormField(
                  height: 10.h, width: 10.w,
                  controller: firstnameController,
                  hintText: 'First name',
                  onSaved: (v) {}, fontSize: 15.sp, fontColor: Colors.black,
                  validator: (v) => v!.isEmpty ? 'First name is required' : null,
                ),
                SizedBox(height: 10.h),

                CustomTextFormField(
                  height: 10.h, width: 10.w,
                  controller: lastnameController,
                  hintText: 'Last name',
                  onSaved: (v) {}, fontSize: 15.sp, fontColor: Colors.black,
                  validator: (v) => v!.isEmpty ? 'Last name is required' : null,
                ),
                SizedBox(height: 10.h),

                CustomTextFormField(
                  maxLength: 11, keyboardType: TextInputType.number,
                  height: 10.h, width: 10.w,
                  controller: mobilenumController,
                  hintText: 'Mobile Number',
                  onSaved: (v) {}, fontSize: 15.sp, fontColor: Colors.black,
                  validator: (v) => v!.length < 11 ? 'Enter 11-digit number' : null,
                ),
                SizedBox(height: 10.h),

                CustomTextFormField(
                  height: 10.h, width: 10.w,
                  controller: usernameController,
                  hintText: 'Username',
                  onSaved: (v) {}, fontSize: 15.sp, fontColor: Colors.black,
                  validator: (v) => v!.isEmpty ? 'Username is required' : null,
                ),
                SizedBox(height: 10.h),

                CustomTextFormField(
                  height: 10.h, width: 10.w,
                  controller: passwordController,
                  isObscure: _obscurePass,
                  hintText: 'Password',
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePass ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscurePass = !_obscurePass),
                  ),
                  onSaved: (v) {}, fontSize: 15.sp, fontColor: Colors.black,
                  validator: passwordValidator,
                ),
                SizedBox(height: 10.h),

                CustomTextFormField(
                  height: 10.h, width: 10.w,
                  controller: confirmpasswordController,
                  isObscure: _obscureConfirm,
                  hintText: 'Confirm Password',
                  suffixIcon: IconButton(
                    icon: Icon(_obscureConfirm ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
                  onSaved: (v) {}, fontSize: 15.sp, fontColor: Colors.black,
                  validator: (v) => v!.isEmpty ? 'Please confirm password' : null,
                ),
                
                // Use SizedBox instead of Spacer to prevent RenderFlex crash
                SizedBox(height: 40.h), 
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('You have an account? ', style: TextStyle(color: Colors.black45, fontSize: 15.sp)),
                    GestureDetector(
                      onTap: () => Navigator.popAndPushNamed(context, '/login'),
                      child: Text('Login here', style: TextStyle(color: FB_DARK_PRIMARY, fontSize: 15.sp, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                CustomInkwellButton(
                  onTap: () => register(),
                  height: 45.h, width: ScreenUtil().screenWidth,
                  fontSize: 15.sp, fontWeight: FontWeight.bold, buttonName: 'Submit',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}