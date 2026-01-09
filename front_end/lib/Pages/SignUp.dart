import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:front_end/Provider/userProvider.dart';

import 'package:front_end/data/services/ApiServices.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final Apiservices apiservices = Apiservices();
  var name = TextEditingController();
  var email = TextEditingController();
  var pass = TextEditingController();
  bool visible = false;
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<Userprovider>(context);
    return Scaffold(
      body: Stack(
        children: [
          ClipPath(
            clipper: BottomEdgeClipper(),
            child: Container(
              width: double.infinity,
              height: 570,
              color: Colors.redAccent,

              child: Center(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 30),
                      child: Image.asset(
                        'assets/images/Applog.png',
                        width: 80,
                        height: 80,
                      ),
                    ),

                    Text(
                      "Arogya Rakta",
                      style: GoogleFonts.robotoSlab(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Hello! Welcome Back",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Sign up to your account",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    SizedBox(height: 10),

                    //Login container
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 240,
            left: 13,

            child: Container(
              height: 320,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white,
                    spreadRadius: 5,
                    blurRadius: 5,
                  ),
                ],
              ),

              child: Column(
                children: [
                  SizedBox(height: 20),
                  SizedBox(
                    width: 280,
                    height: 55,
                    child: TextField(
                      keyboardType: TextInputType.name,
                      controller: name,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        hintText: 'Enter userName',

                        hintStyle: GoogleFonts.poppins(
                          color: Colors.grey.shade500,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                        suffixIcon: Icon(
                          Icons.people,
                          color: Colors.grey,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    height: 55,
                    width: 280,
                    child: TextField(
                      keyboardType: TextInputType.emailAddress,
                      controller: email,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        hintText: 'Enter email',

                        hintStyle: GoogleFonts.poppins(
                          color: Colors.grey.shade500,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                        suffixIcon: Icon(
                          Icons.mail_sharp,
                          color: Colors.grey,
                          size: 22,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),
                  SizedBox(
                    width: 280,
                    height: 55,
                    child: TextField(
                      controller: pass,
                      obscureText: !visible,
                      obscuringCharacter: '*',
                      keyboardType: TextInputType.visiblePassword,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        hintText: 'Enter Password',

                        hintStyle: GoogleFonts.poppins(
                          color: Colors.grey.shade500,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              visible = !visible;
                            });
                          },
                          icon: Icon(
                            visible ? Icons.visibility : Icons.visibility_off,
                            color: Colors.grey,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    width: 200,
                    child: ElevatedButton(
                      onPressed: () {
                        print("hii");
                        print(name.text.toString());
                        apiservices.Register(
                          name.text.toString(),
                          email.text.toString(),
                          pass.text.toString(),
                          context,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 20,
                        backgroundColor: Colors.redAccent,
                      ),
                      child: Text(
                        user.loading ? "Loading......" : "Register",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                          text: "already register then  ? ",
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        TextSpan(
                          text: "Sign in",
                          style: GoogleFonts.poppins(
                            color: Colors.green,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushNamed(context, '/login');
                                },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomEdgeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 70);
    path.lineTo(0, size.height - 40); // left side higher
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height - 150,
      size.width,
      size.height - 170,
    );
    // right side lower
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
