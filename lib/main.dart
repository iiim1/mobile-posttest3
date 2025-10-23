import 'package:flutter/material.dart';

void main() {
  runApp(ManajerKeuanganApp());
}

class ManajerKeuanganApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Money Manager',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.light(
          primary: Color(0xFFFF8A8A),
          secondary: Color(0xFFFFB6C1),
          background: Color(0xFFFFF5F5),
        ),
      ),
      home: WelcomePage(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/welcome': (context) => WelcomePage(),
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/main': (context) => MainNavigationPage(),
      },
    );
  }
}

class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                // Header Section
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Icon(
                          Icons.account_balance_wallet_rounded,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 24),
                      Text(
                        'Money Manager',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF555555),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Kelola keuanganmu dengan mudah\n dan menyenangkan',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF777777),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                // Features Section
                Container(
                  margin: EdgeInsets.symmetric(vertical: 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildFeatureItem('Analytics', Icons.analytics_rounded),
                      _buildFeatureItem('Tabungan', Icons.savings_rounded),
                      _buildFeatureItem('Aman', Icons.security_rounded),
                    ],
                  ),
                ),

                // Button Section
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      // Login Button
                      Container(
                        width: double.infinity,
                        height: 56,
                        margin: EdgeInsets.only(bottom: 16),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/login');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFFF8A8A),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 5,
                          ),
                          child: Text(
                            'Masuk',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      // Register Button
                      Container(
                        width: double.infinity,
                        height: 56,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            side: BorderSide(
                              color: Color(0xFFFF8A8A),
                              width: 2,
                            ),
                          ),
                          child: Text(
                            'Daftar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFF8A8A),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MainNavigationPage(isGuest: true),
                            ),
                          );
                        },
                        child: Text(
                          'Lanjutkan sebagai Guest',
                          style: TextStyle(
                            color: Color(0xFFFF8A8A),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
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
    );
  }

  Widget _buildFeatureItem(String text, IconData icon) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: Colors.white, size: 30),
        ),
        SizedBox(height: 8),
        Text(
          text,
          style: TextStyle(
            color: Color(0xFF555555),
            fontWeight: FontWeight.w500
          ),
        ),
      ],
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = false;
  bool _obscurePassword = true;

  void _showLoginSuccess() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Login berhasil!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
    
    // Navigate to main page after success
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainNavigationPage()),
      );
    });
  }

  void _showForgotPasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Lupa Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Masukkan email untuk reset password:'),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Email Anda',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Link reset password telah dikirim ke email Anda'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Kirim'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8A8A),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: Color(0xFFFF8A8A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Masuk ke Akun',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF555555),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Selamat datang kembali! Silakan masuk ke akunmu',
                style: TextStyle(color: Color(0xFF777777), fontSize: 16),
              ),
              SizedBox(height: 40),

              // Email Field
              Text(
                'Email atau Nomor Telepon',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF555555),
                ),
              ),
              SizedBox(height: 8),
              Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Color(0xFFFFB6C1), width: 1),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 16),
                    Expanded(
                      child: TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'contoh@email.com atau 08xxx',
                          hintStyle: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Password Field
              Text(
                'Password',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF555555),
                ),
              ),
              SizedBox(height: 8),
              Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Color(0xFFFFB6C1), width: 1),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 16),
                    Expanded(
                      child: TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Masukkan password',
                          hintStyle: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                        color: Color(0xFFFF8A8A),
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    SizedBox(width: 8),
                  ],
                ),
              ),
              SizedBox(height: 16),

              // Remember Me & Forgot Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _rememberMe = !_rememberMe;
                          });
                        },
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: _rememberMe ? Color(0xFFFF8A8A) : Colors.white,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: Color(0xFFFF8A8A)),
                          ),
                          child: _rememberMe 
                            ? Icon(Icons.check, size: 14, color: Colors.white)
                            : null,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text('Ingat saya', style: TextStyle(color: Color(0xFF555555))),
                    ],
                  ),
                  GestureDetector(
                    onTap: _showForgotPasswordDialog,
                    child: Text('Lupa Password?', 
                      style: TextStyle(color: Color(0xFFFF8A8A), fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
              SizedBox(height: 30),

              // Login Button
              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Harap isi semua field'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      _showLoginSuccess();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    'Masuk',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: Color(0xFFFFB6C1))),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('atau', style: TextStyle(color: Color(0xFF777777))),
                  ),
                  Expanded(child: Divider(color: Color(0xFFFFB6C1))),
                ],
              ),
              SizedBox(height: 20),

              // Register Link
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterPage()),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: 'Belum punya akun? ',
                      style: TextStyle(color: Color(0xFF777777)),
                      children: [
                        TextSpan(
                          text: 'Daftar di sini',
                          style: TextStyle(
                            color: Color(0xFFFF8A8A),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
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

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _agreeToTerms = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  void _showRegisterSuccess() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Registrasi berhasil! Silakan login.'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 3),
      ),
    );
    
    // Navigate back to login after success
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }

  void _showTermsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Syarat & Ketentuan'),
        content: SingleChildScrollView(
          child: Text(
            '1. Data yang Anda masukkan akan disimpan secara aman\n\n'
            '2. Anda bertanggung jawab atas keakuratan data yang dimasukkan\n\n'
            '3. Aplikasi ini hanya untuk tujuan manajemen keuangan pribadi\n\n'
            '4. Kami tidak akan membagikan data Anda kepada pihak ketiga',
            style: TextStyle(fontSize: 14),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: TextStyle(color: Color(0xFFFF8A8A))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: Color(0xFFFF8A8A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Buat Akun Baru',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF555555),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Isi data diri untuk mulai mengelola keuangan',
                style: TextStyle(color: Color(0xFF777777), fontSize: 16),
              ),
              SizedBox(height: 40),

              _buildFormField('Nama Lengkap', _nameController),
              SizedBox(height: 20),
              _buildFormField('Email', _emailController),
              SizedBox(height: 20),
              _buildFormField('Nomor Telepon', _phoneController),
              SizedBox(height: 20),
              _buildPasswordField('Password', _passwordController, _obscurePassword, () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              }),
              SizedBox(height: 20),
              _buildPasswordField('Konfirmasi Password', _confirmPasswordController, _obscureConfirmPassword, () {
                setState(() {
                  _obscureConfirmPassword = !_obscureConfirmPassword;
                });
              }),
              SizedBox(height: 20),

              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _agreeToTerms = !_agreeToTerms;
                      });
                    },
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: _agreeToTerms ? Color(0xFFFF8A8A) : Colors.white,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Color(0xFFFF8A8A)),
                      ),
                      child: _agreeToTerms 
                        ? Icon(Icons.check, size: 14, color: Colors.white)
                        : null,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: _showTermsDialog,
                      child: RichText(
                        text: TextSpan(
                          text: 'Saya menyetujui ',
                          style: TextStyle(color: Color(0xFF777777)),
                          children: [
                            TextSpan(
                              text: 'Syarat & Ketentuan ',
                              style: TextStyle(
                                color: Color(0xFFFF8A8A),
                                fontWeight: FontWeight.bold
                              ),
                            ),
                            TextSpan(text: 'dan '),
                            TextSpan(
                              text: 'Kebijakan Privasi',
                              style: TextStyle(
                                color: Color(0xFFFF8A8A),
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),

              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ElevatedButton(
                  onPressed: _agreeToTerms ? () {
                    if (_nameController.text.isEmpty || 
                        _emailController.text.isEmpty || 
                        _phoneController.text.isEmpty || 
                        _passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Harap isi semua field'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else if (_passwordController.text != _confirmPasswordController.text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Password dan konfirmasi password tidak cocok'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      _showRegisterSuccess();
                    }
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    'Daftar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: 'Sudah punya akun? ',
                      style: TextStyle(color: Color(0xFF777777)),
                      children: [
                        TextSpan(
                          text: 'Masuk di sini',
                          style: TextStyle(
                            color: Color(0xFFFF8A8A),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500, 
            color: Color(0xFF555555)
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Color(0xFFFFB6C1), width: 1),
          ),
          child: Row(
            children: [
              SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Masukkan ${label.toLowerCase()}',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(String label, TextEditingController controller, bool obscureText, VoidCallback onToggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500, 
            color: Color(0xFF555555)
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Color(0xFFFFB6C1), width: 1),
          ),
          child: Row(
            children: [
              SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscureText,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Masukkan ${label.toLowerCase()}',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Color(0xFFFF8A8A),
                ),
                onPressed: onToggle,
              ),
              SizedBox(width: 8),
            ],
          ),
        ),
      ],
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  final bool isGuest;

  const MainNavigationPage({Key? key, this.isGuest = false}) : super(key: key);

  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    DashboardPage(),
    TransactionPage(),
    TargetPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFFFF8A8A),
          unselectedItemColor: Colors.grey[600],
          selectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: TextStyle(fontSize: 12),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_rounded),
              label: 'Transaksi',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.savings_rounded),
              label: 'Target',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  void _showAddIncomeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Tambah Pemasukan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Jumlah',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Pemasukan berhasil ditambahkan'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Simpan'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8A8A),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddExpenseDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Tambah Pengeluaran'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Jumlah',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Pengeluaran berhasil ditambahkan'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Simpan'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8A8A),
            ),
          ),
        ],
      ),
    );
  }

  void _showSavingsTargetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Buat Target Tabungan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Nama Target',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Target Amount',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Tanggal Target',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Target tabungan berhasil dibuat'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Buat Target'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8A8A),
            ),
          ),
        ],
      ),
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Laporan Keuangan'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.arrow_downward, color: Colors.green),
                title: Text('Total Pemasukan'),
                trailing: Text('Rp 3.000.000', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              ListTile(
                leading: Icon(Icons.arrow_upward, color: Colors.red),
                title: Text('Total Pengeluaran'),
                trailing: Text('Rp 950.000', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              ListTile(
                leading: Icon(Icons.savings, color: Colors.blue),
                title: Text('Total Tabungan'),
                trailing: Text('Rp 800.000', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              Divider(),
              ListTile(
                title: Text('Saldo Bersih', style: TextStyle(fontWeight: FontWeight.bold)),
                trailing: Text('Rp 2.050.000', 
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: TextStyle(color: Color(0xFFFF8A8A))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F5),
      appBar: AppBar(
        title: Text(
          'Money Manager',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF555555)),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFFFFF0F0),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Color(0xFFFF8A8A)),
            ),
            child: Text(
              'Guest Mode',
              style: TextStyle(color: Color(0xFFFF8A8A), fontSize: 12),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Guest Info
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFF0F0), Color(0xFFFFF8F8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Color(0xFFFFE4E4)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: Color(0xFFFF8A8A), size: 20),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Anda menggunakan mode Guest. Data akan tersimpan secara lokal di perangkat ini.',
                      style: TextStyle(color: Color(0xFF777777), fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            // Total Balance Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24.0),
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.2),
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Saldo', 
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                  SizedBox(height: 8),
                  Text(
                    'Rp 4.000.000',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildMiniCard('Pemasukan', 'Rp 3.000.000', Colors.white),
                      _buildMiniCard('Pengeluaran', 'Rp 950.000', Colors.white),
                    ],
                  ),
                ],
              ),
            ),

            // Quick Actions
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Aksi Cepat',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF555555),
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildActionButton(
                        'Tambah\nPemasukan', 
                        Icons.add_chart_rounded, 
                        () => _showAddIncomeDialog(context)
                      ),
                      _buildActionButton(
                        'Tambah\nPengeluaran', 
                        Icons.money_off_rounded, 
                        () => _showAddExpenseDialog(context)
                      ),
                      _buildActionButton(
                        'Target\nTabungan', 
                        Icons.savings_rounded, 
                        () => _showSavingsTargetDialog(context)
                      ),
                      _buildActionButton(
                        'Laporan', 
                        Icons.analytics_rounded, 
                        () => _showReportDialog(context)
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Sumber Dana Section
            _buildSection(
              title: 'Sumber Dana',
              children: [
                _buildListItem('Cash', 'Rp 500.000', Icons.wallet_rounded),
                _buildListItem('Bank', 'Rp 2.500.000', Icons.account_balance_rounded),
                _buildListItem('E-Wallet', 'Rp 1.000.000', Icons.phone_iphone_rounded),
              ],
            ),

            // Kategori Pengeluaran Section
            _buildSection(
              title: 'Kategori Pengeluaran',
              children: [
                _buildProgressItem('Makanan', 'Rp 450.000 / Rp 500.000', 90, Icons.restaurant_rounded),
                _buildProgressItem('Transportasi', 'Rp 280.000 / Rp 300.000', 93, Icons.directions_car_rounded),
                _buildProgressItem('Hiburan', 'Rp 150.000 / Rp 200.000', 75, Icons.movie_rounded),
                _buildProgressItem('Tabungan', 'Rp 800.000 / Rp 1.000.000', 80, Icons.savings_rounded),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniCard(String title, String amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: color, fontSize: 12)),
        SizedBox(height: 4),
        Text(
          amount,
          style: TextStyle(
            color: color, 
            fontWeight: FontWeight.w600,
            fontSize: 14
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF555555)),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
                color: Color(0xFF555555)
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildListItem(String title, String value, IconData icon) {
    return ListTile(
      leading: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      trailing: Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildProgressItem(String title, String budget, int progress, IconData icon) {
    return ListTile(
      leading: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
          SizedBox(height: 4),
          Text(budget, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          SizedBox(height: 6),
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress / 100,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionPage extends StatelessWidget {
  final List<Map<String, dynamic>> transactions = [
    {'title': 'Gaji Bulan Ini', 'amount': 'Rp 3.000.000', 'time': 'Hari ini', 'type': 'income'},
    {'title': 'Makan Siang', 'amount': 'Rp 50.000', 'time': 'Hari ini', 'type': 'expense'},
    {'title': 'Bensin Motor', 'amount': 'Rp 20.000', 'time': 'Hari ini', 'type': 'expense'},
    {'title': 'Setoran Tabungan', 'amount': 'Rp 500.000', 'time': 'Kemarin', 'type': 'saving'},
  ];

  void _showAddTransactionDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Tambah Transaksi',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Jumlah',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: ['Pemasukan', 'Pengeluaran', 'Tabungan']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) {},
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Batal'),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Transaksi berhasil ditambahkan'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    child: Text('Simpan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF8A8A),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ],
        ),
      ),
    );
  }

  void _showTransactionDetail(BuildContext context, Map<String, dynamic> transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Detail Transaksi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Deskripsi: ${transaction['title']}'),
            SizedBox(height: 8),
            Text('Jumlah: ${transaction['amount']}'),
            SizedBox(height: 8),
            Text('Waktu: ${transaction['time']}'),
            SizedBox(height: 8),
            Text('Tipe: ${transaction['type']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: TextStyle(color: Color(0xFFFF8A8A))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F5),
      appBar: AppBar(
        title: Text(
          'Transaksi', 
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF555555))
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Color(0xFFFFF5F5),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Color(0xFFFFE4E4)),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 16),
                        Icon(Icons.search_rounded, color: Color(0xFFFF8A8A)),
                        SizedBox(width: 8),
                        Text(
                          'Cari transaksi...',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFF0F0),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFFFFE4E4)),
                  ),
                  child: Icon(Icons.filter_list_rounded, color: Color(0xFFFF8A8A)),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return GestureDetector(
                  onTap: () => _showTransactionDetail(context, transaction),
                  child: _buildTransactionItem(
                    transaction['title']!,
                    transaction['amount']!,
                    transaction['time']!,
                    transaction['type']!,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTransactionDialog(context),
        backgroundColor: Color(0xFFFF8A8A),
        child: Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }

  Widget _buildTransactionItem(String title, String amount, String time, String type) {
    IconData icon;
    Color color;
    
    switch (type) {
      case 'income':
        icon = Icons.arrow_downward_rounded;
        color = Colors.green;
        break;
      case 'expense':
        icon = Icons.arrow_upward_rounded;
        color = Colors.red;
        break;
      case 'saving':
        icon = Icons.savings_rounded;
        color = Colors.blue;
        break;
      default:
        icon = Icons.account_balance_wallet_rounded;
        color = Color(0xFFFF8A8A);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
                SizedBox(height: 4),
                Text(time, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
              ],
            ),
          ),
          Text(
            amount, 
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: type == 'income' ? Colors.green : Colors.red
            )
          ),
        ],
      ),
    );
  }
}

class TargetPage extends StatelessWidget {
  final List<Map<String, dynamic>> targets = [
    {'title': 'Beli Laptop Gaming', 'progress': 'Rp 500.000 / Rp 10.000.000', 'percentage': 5},
    {'title': 'Dana Darurat', 'progress': 'Rp 300.000 / Rp 5.000.000', 'percentage': 6},
    {'title': 'Liburan Akhir Tahun', 'progress': 'Rp 0 / Rp 8.000.000', 'percentage': 0},
  ];

  void _showAddTargetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Buat Target Baru'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Nama Target',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Target Amount',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Tanggal Target',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Target berhasil dibuat'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Buat Target'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8A8A),
            ),
          ),
        ],
      ),
    );
  }

  void _showTargetDetail(BuildContext context, Map<String, dynamic> target) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Detail Target'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${target['title']}'),
            SizedBox(height: 8),
            Text('Progress: ${target['progress']}'),
            SizedBox(height: 8),
            Text('Persentase: ${target['percentage']}%'),
            SizedBox(height: 16),
            LinearProgressIndicator(
              value: target['percentage'] / 100,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF8A8A)),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: TextStyle(color: Color(0xFFFF8A8A))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Berhasil menambah tabungan untuk target ini'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Tambah Tabungan'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8A8A),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F5),
      appBar: AppBar(
        title: Text(
          'Target Tabungan',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF555555)),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: targets.length,
        itemBuilder: (context, index) {
          final target = targets[index];
          return GestureDetector(
            onTap: () => _showTargetDetail(context, target),
            child: _buildTargetItem(
              target['title']!,
              target['progress']!,
              target['percentage']!,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTargetDialog(context),
        backgroundColor: Color(0xFFFF8A8A),
        child: Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }

  Widget _buildTargetItem(String title, String progress, int percentage) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.savings_rounded, color: Colors.white),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(progress, style: TextStyle(color: Colors.grey[600])),
                  ],
                ),
              ),
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFF8A8A)
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Container(
            height: 8,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percentage / 100,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pengaturan'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.language, color: Color(0xFFFF8A8A)),
                title: Text('Bahasa'),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: Icon(Icons.color_lens, color: Color(0xFFFF8A8A)),
                title: Text('Tema'),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: Icon(Icons.notifications, color: Color(0xFFFF8A8A)),
                title: Text('Notifikasi'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: TextStyle(color: Color(0xFFFF8A8A))),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Keluar'),
        content: Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => WelcomePage()),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Berhasil keluar'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Keluar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8A8A),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F5),
      appBar: AppBar(
        title: Text(
          'Profil', 
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF555555))
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFF8A8A), Color(0xFFFFB6C1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.2),
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(45),
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      size: 40,
                      color: Color(0xFFFF8A8A),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Guest',
                    style: TextStyle(
                      fontSize: 22, 
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'guest@gmail.com',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildProfileStat('Transaksi', '128', Colors.white),
                      _buildProfileStat('Target', '4', Colors.white),
                      _buildProfileStat('Saldo', 'Rp 4M', Colors.white),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Menu Settings
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildMenuOption('Pengaturan', Icons.settings_rounded, 
                    () => _showSettingsDialog(context)),
                  _buildMenuOption('Privasi & Keamanan', Icons.security_rounded, () {}),
                  _buildMenuOption('Notifikasi', Icons.notifications_rounded, () {}),
                  _buildMenuOption('Bantuan & Dukungan', Icons.help_rounded, () {}),
                  _buildMenuOption('Keluar', Icons.logout_rounded, 
                    () => _showLogoutDialog(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileStat(String title, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18, 
            fontWeight: FontWeight.bold,
            color: color
          ),
        ),
        SizedBox(height: 4),
        Text(
          title, 
          style: TextStyle(
            fontSize: 12,
            color: color.withOpacity(0.8)
          )
        ),
      ],
    );
  }

  Widget _buildMenuOption(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: Color(0xFFFFF0F0),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Color(0xFFFF8A8A), size: 20),
      ),
      title: Text(
        title, 
        style: TextStyle(fontWeight: FontWeight.w500)
      ),
      trailing: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: Color(0xFFFFF0F0),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          Icons.chevron_right_rounded, 
          size: 18, 
          color: Color(0xFFFF8A8A)
        ),
      ),
      onTap: onTap,
    );
  }
}