import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:stellarc/views/home_page.dart';
import 'package:stellarc/views/login_page.dart';





class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  /// EMAIL SIGNUP

  Future<void> signUpWithEmail() async {

    if (!_formKey.currentState!.validate()) return;

    try {

      setState(() => isLoading = true);

      final UserCredential userCredential =
      await _auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await userCredential.user!
          .updateDisplayName(nameController.text.trim());

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Account Created Successfully"),
        ),
      );

       
       Navigator.push(
       context,
       MaterialPageRoute(builder: (_) => const HomeScreen()),
     );


    } on FirebaseAuthException catch (e) {

      String message = "Signup failed";

      if (e.code == "email-already-in-use") {
        message = "Email already exists";
      } else if (e.code == "weak-password") {
        message = "Password must be at least 6 characters";
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));

    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  
  /// GOOGLE SIGNUP

  Future<void> signUpWithGoogle() async {
    try {

      setState(() => isLoading = true);

      final googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize();

      final GoogleSignInAccount? googleUser =
      await googleSignIn.authenticate();

      if (googleUser == null) return;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Google Sign Up Successful"),
        ),
      );

      Navigator.push(
       context,
       MaterialPageRoute(builder: (_) => const HomeScreen()),
     );


    } catch (e) {
      debugPrint(e.toString());
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

 
  /// UI BUILD
  
  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [

          /// Background Image
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/backgroundImage.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),

              child: Form(
                key: _formKey,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    SizedBox(height: size.height * 0.03),

                    ShaderMask(
                       shaderCallback:(bounds){ 
                        return const LinearGradient(
                           begin: Alignment.topLeft,
                            end: Alignment.bottomRight, 
                            colors: [
                               Color(0xFFB994BD),
                               Color.fromARGB(255, 100, 50, 94),
                               Color(0xFF70B2CB),
                               
                            ],

                     
                              stops: [0.20, 0.48, 0.59],
                            ).createShader(bounds);
                         },

                    /// Title 
                       child: const Text(
                       "Hi",
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                         color: Colors.white,
                      ),
                    ),
                  ),

                    const SizedBox(height: 0),
                    
                    ShaderMask(
                       shaderCallback:(bounds){ 
                        return const LinearGradient(
                           begin: Alignment.topLeft,
                            end: Alignment.bottomRight, 
                            colors: [
                               Color(0xFFFFFFFF),
                               Color (0xFF8EE3F5),
                               Color(0xFFA7D8FF),
                               Color(0xFF70B2CB),

                              
                            ],

                     
                              stops: [0.20, 0.48, 0.59, 0.81],
                            ).createShader(bounds);
                         },


                    child: const Text(
                      "Create a new account !",
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.white70,
                      ),
                    ),
                  ),

                    SizedBox(height: size.height * 0.07),

                    /// name field
                    TextFormField(
                      controller: nameController,
                      style: const TextStyle(color: Colors.white),

                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.person,color: Colors.grey),
                        labelText: "Name",
                        labelStyle: const TextStyle(color: Colors.white70,
                        fontSize: 15),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.12),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,

                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Name is required";
                        }

                        if (value.trim().length < 2) {
                          return "Name must be at least 2 characters";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: size.height * 0.04),

                    /// email field
                    TextFormField(
                      controller: emailController,
                      style: const TextStyle(color: Colors.white),

                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email,color: Colors.grey),
                        labelText: "Email",
                        labelStyle: const TextStyle(color: Colors.white70,
                        fontSize: 15),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.12),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,

                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      validator: (value) {

                        if (value == null || value.trim().isEmpty) {
                          return "Email is required";
                        }

                        final regex =
                        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                        if (!regex.hasMatch(value.trim())) {
                          return "Enter valid email";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: size.height * 0.04),

                    /// password field
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      style: const TextStyle(color: Colors.white),

                      decoration: InputDecoration(
                        
                        prefixIcon: const Icon(Icons.lock, color:Colors.grey),
                        labelText: "Password",
                        labelStyle: const TextStyle(color: Colors.white70,
                        fontSize: 15),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.12),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,

                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      validator: (value) {

                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }

                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: size.height * 0.12),

                    /// signup button
                    ElevatedButton(
                      onPressed: isLoading ? null : signUpWithEmail,

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color.fromARGB(170, 110, 110, 112),
                        foregroundColor: Colors.white,
                        minimumSize: Size(size.width, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),

                      child: isLoading
                          ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                          : const Text(
                        "Sign Up",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),

                    SizedBox(height: size.height * 0.03),

                    ///  or divider
                    Row(
                      children: const [
                        Expanded(child: Divider(color: Colors.white54)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text("OR",
                              style: TextStyle(color: Colors.white70)),
                        ),
                        Expanded(child: Divider(color: Colors.white54)),
                      ],
                    ),

                    SizedBox(height: size.height * 0.04),

                    /// google signup button
                    OutlinedButton.icon(
                      onPressed: isLoading ? null : signUpWithGoogle,

                      icon: Image.asset(
                        'assets/google.png',
                        height: 22,
                      ),

                      label: const Text("Sign up with Google"),
                      

                

                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        foregroundColor: Colors.white,
                        minimumSize: Size(size.width, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    const Spacer(),

                    /// bottom navigation
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          const Text(
                            "Already have an account? ",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16, 
                              ),
                                
                                                                                                            
                          ),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context ,
                                MaterialPageRoute(builder: (context) => LoginScreen()));
                            },

                            child: const Text(
                              "Login",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: size.height * 0.08),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}