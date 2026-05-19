import 'package:flutter/material.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({super.key});

  @override
  State<Editprofile> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<Editprofile> {
  // Text Controllers
  final TextEditingController _nameController = TextEditingController(text: "Michale");
  final TextEditingController _emailController = TextEditingController(text: "MichaleKinny@gmail.com");
  final TextEditingController _usernameController = TextEditingController(text: "@MichaleMcKinny");
  final TextEditingController _passwordController = TextEditingController(text: "••••••••••");
  final TextEditingController _phoneController = TextEditingController(text: "(208) 555-0112");

  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Hitung tinggi bagian merah sama seperti di profile
    final screenHeight = MediaQuery.of(context).size.height;
    final appBarHeight = AppBar().preferredSize.height;
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final redSectionHeight = (screenHeight / 3) - appBarHeight - statusBarHeight;

    return Scaffold(
      backgroundColor: const Color(0xFFFDE7E4),

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: const Color(0xFF8B0000),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "My Profile",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          // ✅ UBAH: Icon centang hijau seperti di Figma (tanpa background)
          IconButton(
            icon: const Icon(Icons.check, color: Colors.green),
            onPressed: () {
              _saveProfile();
            },
          ),
        ],
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= PROFILE PICTURE SECTION =================
            Container(
              width: double.infinity,
              height: redSectionHeight,
              decoration: const BoxDecoration(
                color: Color(0xFF8B0000),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Center(
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 4,
                          ),
                        ),
                        child: const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage("assets/gambar/gam1.png"),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            _changeProfilePicture();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Color(0xFF8B0000),
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ================= FORM SECTION =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name Field
                  _buildLabel("Name"),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _nameController,
                    hintText: "Marvin McKinny",
                  ),

                  const SizedBox(height: 20),

                  // Email Field
                  _buildLabel("E mail address"),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _emailController,
                    hintText: "@Marvin McKinny gmail.com",
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 20),

                  // Username Field
                  _buildLabel("User name"),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _usernameController,
                    hintText: "@Marvin McKinny",
                  ),

                  const SizedBox(height: 20),

                  // Password Field
                  _buildLabel("Password"),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _passwordController,
                    hintText: "••••••••••",
                    obscureText: !_isPasswordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.black45,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Phone Number Field
                  _buildLabel("Phone number"),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _phoneController,
                    hintText: "(208) 555-0112",
                    keyboardType: TextInputType.phone,
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar: Container(
        height: 61,
        decoration: BoxDecoration(
          color: const Color(0xFF8B0000),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: Colors.white, size: 32),
              onPressed: () {
                Navigator.pushNamed(context, '/home');
              },
            ),
            IconButton(
              icon: const Icon(Icons.grid_view, color: Colors.white, size: 32),
              onPressed: () {
                Navigator.pushNamed(context, '/category');
              },
            ),
            IconButton(
              icon: const Icon(Icons.person, color: Colors.white, size: 32),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ================= BUILD LABEL =================
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  // ================= BUILD TEXT FIELD =================
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE8E8E8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontSize: 15,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.black.withOpacity(0.4),
            fontSize: 15,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: InputBorder.none,
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }

  // ================= SAVE PROFILE =================
  void _saveProfile() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Profile updated successfully!"),
        backgroundColor: Color(0xFF8B0000),
        duration: Duration(seconds: 2),
      ),
    );
    Navigator.pop(context);
  }

  // ================= CHANGE PROFILE PICTURE =================
  void _changeProfilePicture() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera, color: Color(0xFF8B0000)),
                title: const Text("Take Photo"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Open camera
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Color(0xFF8B0000)),
                title: const Text("Choose from Gallery"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Open gallery
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text("Remove Photo"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Remove photo
                },
              ),
            ],
          ),
        );
      },
    );
  }
}