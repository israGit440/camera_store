// import 'package:flutter/material.dart';
// import 'app_colors.dart';
// import 'home_screen.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   // تعريف المتحكمات لقراءة النص من الحقول
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(25.0),
//         child: Center(
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 const Icon(Icons.camera_alt, size: 80, color: AppColors.navyDark),
//                 const SizedBox(height: 20),
//                 const Text(
//                   "مرحباً بك في متجر الكاميرات",
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.navyDark, fontFamily: 'SerifDisplay'),
//                 ),
//                 const SizedBox(height: 40),
//                 // حقل الإيميل مع إضافة الـ controller
//                 TextField(
//                   controller: emailController,
//                   decoration: InputDecoration(
//                     hintText: "البريد الإلكتروني",
//                     prefixIcon: const Icon(Icons.email, color: AppColors.blueMid),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
//                   ),
//                 ),
//                 const SizedBox(height: 15),
//                 // حقل كلمة المرور مع إضافة الـ controller
//                 TextField(
//                   controller: passwordController,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     hintText: "كلمة المرور",
//                     prefixIcon: const Icon(Icons.lock, color: AppColors.blueMid),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 SizedBox(
//                   width: double.infinity,
//                   height: 55,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       // التحقق من أن الحقول ليست فارغة
//                       if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
//                       } else {
//                         // إظهار رسالة خطأ إذا كانت الحقول فارغة
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text("الرجاء إدخال البريد الإلكتروني وكلمة المرور"),
//                             backgroundColor: Colors.red,
//                           ),
//                         );
//                       }
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.blueDeep,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//                     ),
//                     child: const Text("تسجيل الدخول", style: TextStyle(fontSize: 18, color: Colors.white)),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'app_colors.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Icon(Icons.camera_alt, size: 80, color: AppColors.navyDark),
                const SizedBox(height: 20),
                const Text(
                  "مرحباً بك في متجر الكاميرات",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navyDark,
                  ),
                ),
                const SizedBox(height: 40),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "البريد الإلكتروني",
                    prefixIcon: const Icon(Icons.email, color: AppColors.blueMid),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "كلمة المرور",
                    prefixIcon: const Icon(Icons.lock, color: AppColors.blueMid),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blueDeep,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      "تسجيل الدخول",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                // زر إنشاء حساب جديد
                TextButton(
                  onPressed: _isLoading ? null : _register,
                  child: const Text(
                    "ليس لديك حساب؟ إنشاء حساب جديد",
                    style: TextStyle(color: AppColors.blueMid),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _login() async {
    setState(() => _isLoading = true);

    try {
      final result = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }

      // ✅ غيري الـ catch بهذا
    } catch (e) {
      print('ERROR TYPE: ${e.runtimeType}');
      print('ERROR: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.runtimeType.toString()),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    setState(() => _isLoading = false);
  }

  void _register() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("الرجاء إدخال البريد الإلكتروني وكلمة المرور"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    } catch (e) {
      if (mounted) {
        String message = 'حدث خطأ، حاولي مرة أخرى';

        if (e is FirebaseAuthException) {
          if (e.code == 'email-already-in-use') message = 'البريد مسجل مسبقاً';
          else if (e.code == 'weak-password') message = 'كلمة المرور ضعيفة جداً';
          else if (e.code == 'invalid-email') message = 'البريد الإلكتروني غير صحيح';
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: Colors.red),
        );
      }
    }

    setState(() => _isLoading = false);
  }
}