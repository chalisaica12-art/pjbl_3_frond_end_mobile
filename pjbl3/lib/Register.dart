import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<Register> {
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;
  bool _isAgreed = false;
  bool _showSuccessBanner = false;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  void _handleRegister() {
    if (!_isAgreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree with privacy policy'),
          backgroundColor: Color(0xff73090D),
        ),
      );
      return;
    }

    if (_emailController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: Color(0xff73090D),
        ),
      );
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password does not match'),
          backgroundColor: Color(0xff73090D),
        ),
      );
      return;
    }

    setState(() => _showSuccessBanner = true);

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/Home');
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          Expanded(
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.06,
                  vertical: 25,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Tombol Back
                    GestureDetector(
                      onTap: () => Navigator.pushReplacementNamed(context, '/Login'),
                      child: const Icon(Icons.arrow_back, color: Colors.black),
                    ),

                    SizedBox(height: screenHeight * 0.03),
                    Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: screenWidth * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Continue registration',
                      style: TextStyle(
                        fontSize: screenWidth * 0.04,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.04),

                    // Email
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Email Address',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: screenWidth * 0.035)),
                        Text('Phone Number?',
                            style: TextStyle(fontSize: screenWidth * 0.03)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: 'Enter email address',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 16, vertical: screenHeight * 0.018),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Password
                    Text('Password',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.035)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _passwordController,
                      obscureText: _isPasswordObscured,
                      decoration: InputDecoration(
                        hintText: 'Create password',
                        suffixIcon: IconButton(
                          icon: Icon(_isPasswordObscured
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined),
                          onPressed: () => setState(
                              () => _isPasswordObscured = !_isPasswordObscured),
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 16, vertical: screenHeight * 0.018),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Confirm Password
                    Text('Confirm Password',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.035)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _confirmPasswordController,
                      obscureText: _isConfirmPasswordObscured,
                      decoration: InputDecoration(
                        hintText: 'Re-enter password',
                        suffixIcon: IconButton(
                          icon: Icon(_isConfirmPasswordObscured
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined),
                          onPressed: () => setState(() =>
                              _isConfirmPasswordObscured =
                                  !_isConfirmPasswordObscured),
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 16, vertical: screenHeight * 0.018),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    // Checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: _isAgreed,
                          activeColor: const Color(0xff73090D),
                          onChanged: (val) =>
                              setState(() => _isAgreed = val ?? false),
                        ),
                        Text('I agree with privacy policy',
                            style: TextStyle(fontSize: screenWidth * 0.035)),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.035),

                    // Tombol Sign Up
                    GestureDetector(
                      onTap: _handleRegister,
                      child: Container(
                        width: double.infinity,
                        height: screenHeight * 0.062,
                        decoration: BoxDecoration(
                          color: const Color(0xff73090D),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: screenWidth * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.025),

                    Center(
                      child: Text(
                        '---- Or continue with ----',
                        style: TextStyle(
                            color: Colors.black, fontSize: screenWidth * 0.035),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.025),

                    // Ikon Sosial Media
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/gambar/icongoogle.png',
                            width: screenWidth * 0.08,
                            height: screenWidth * 0.08),
                        SizedBox(width: screenWidth * 0.07),
                        Image.asset('assets/gambar/iconfacebook.png',
                            width: screenWidth * 0.08,
                            height: screenWidth * 0.08),
                        SizedBox(width: screenWidth * 0.07),
                        Image.asset('assets/gambar/iconapple.png',
                            width: screenWidth * 0.08,
                            height: screenWidth * 0.08),
                      ],
                    ),

                    SizedBox(height: screenHeight * 0.04),

                    // Sudah punya akun
                    GestureDetector(
                      onTap: () =>
                          Navigator.pushReplacementNamed(context, '/Login'),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have an account? ',
                              style: TextStyle(fontSize: screenWidth * 0.035)),
                          Text(
                            'Login',
                            style: TextStyle(
                              color: const Color(0xff73090D),
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.035,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── GREEN BANNER - teks di kiri ──
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            height: _showSuccessBanner ? 56 : 0,
            color: Colors.green,
            width: double.infinity,
            child: _showSuccessBanner
                ? Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Register Successful! ✓',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.042,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}