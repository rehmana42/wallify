import 'package:flutter/material.dart';
import 'package:front_end/Provider/userProvider.dart';
import 'package:front_end/data/services/ApiServices.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Userprofile extends StatefulWidget {
  const Userprofile({super.key});
  @override
  State<StatefulWidget> createState() => UserProfileState();
}

class UserProfileState extends State<Userprofile> {
  dynamic userProfile;
  Apiservices apiservices = Apiservices();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchUser();
  }

  Future<void> fetchUser() async {
    final user = await apiservices.getProfile(context);
    print(user);
    setState(() {
      userProfile = user;
    });
    // print(userProfile['name']);
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<Userprovider>(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        shadowColor: Colors.black.withOpacity(0.5),
        centerTitle: true,
        title: Text(
          "Profile",
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child:
            user.loading == true
                ? CircularProgressIndicator()
                : Column(
                  children: [
                    SizedBox(height: 30),
                    Center(
                      child: Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 183, 193, 198),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Icon(
                          Icons.person_rounded,
                          size: 100,
                          color: Colors.blueGrey,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      userProfile != null ? userProfile['name'] : "",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),

                    //blood type
                    Container(
                      height: 40,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          Icon(
                            Icons.bloodtype,
                            size: 20,
                            color: Colors.redAccent,
                          ),
                          SizedBox(width: 5),
                          Text(
                            userProfile != null ? userProfile['bloodType'] : "",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    //city
                    SizedBox(height: 20),
                    Container(
                      height: 40,
                      width: 130,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          Icon(
                            Icons.location_on,
                            size: 20,
                            color: Colors.redAccent,
                          ),
                          SizedBox(width: 5),
                          Text(
                            userProfile != null
                                ? userProfile['address']['city']
                                : '',
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    //email
                    SizedBox(height: 20),
                    Container(
                      height: 40,
                      width: 200,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          Icon(Icons.email, size: 20, color: Colors.redAccent),
                          SizedBox(width: 5),
                          Text(
                            userProfile != null ? userProfile['email'] : "",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    //phone number
                    SizedBox(height: 20),
                    Container(
                      height: 40,
                      width: 160,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          Icon(Icons.phone, size: 20, color: Colors.redAccent),
                          SizedBox(width: 5),
                          Text(
                            userProfile != null ? userProfile['phone'] : "",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    //update profile button
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/profile');
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        minimumSize: Size(180, 45),
                      ),
                      child: Text(
                        "Update",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
      ),
    );
  }
}
