import 'package:flutter/material.dart';
import 'package:front_end/Provider/userProvider.dart';
import 'package:front_end/data/services/ApiServices.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;
  List<dynamic>? bloodRequest;
  bool isLoading = false;
  Apiservices apiservices = Apiservices();

  final List<Map<String, String>> actions = [
    {"title": "Request Blood", "icon": 'assets/images/bloodBeg.png'},
    {
      "title": "Donate blood",
      "icon": 'assets/images/blood-donation_2862141.png',
    },
    {"title": "Find Donor", "icon": 'assets/images/bloodDrop.png'},
    {"title": "HelpLine Number", "icon": 'assets/images/siren.png'},
  ];

  @override
  void initState() {
    super.initState();
    selectedIndex = 0;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchData();
    });
  }

  Future<void> fetchData() async {
    //set the loading
    setState(() {
      isLoading = true;
    });

    var request = await apiservices.allrequest(context);
    setState(() {
      bloodRequest = request;
      isLoading = false;
    });
  }

  void _onTap(int index) {
    setState(() => selectedIndex = index);

    if (index == 0) {
      // Navigate or action for Request Blood
    } else if (index == 1) {
      Navigator.pushNamed(context, '/userprofile');
    } else if (index == 2) {
      final user = Provider.of<Userprovider>(context, listen: false);
      user.clearToken();
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<Userprovider>(context, listen: true);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 50),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: RichText(
                              text: TextSpan(
                                children: <TextSpan>[
                                  TextSpan(
                                    text: "Welcome,",
                                    style: GoogleFonts.roboto(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: " Abdul",
                                    style: GoogleFonts.roboto(
                                      fontSize: 22,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 11),
                            child: Text(
                              "Let's make a difference together",
                              style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              'Your Blood Saves Lives',
                              style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, "/notification");
                            },
                            child: Container(
                              height: 35,
                              width: 35,
                              margin: EdgeInsets.only(top: 42, left: 60),
                              decoration: BoxDecoration(
                                color: Colors.white38,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.notifications_rounded,
                                size: 30,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () async {
                              await fetchData();
                              setState(() {});
                            },
                            child: Container(
                              height: 35,
                              width: 35,
                              margin: EdgeInsets.only(top: 42, left: 60),
                              decoration: BoxDecoration(
                                color: Colors.white38,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.refresh,
                                size: 30,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Quick Actions Title
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                'Quick Actions ',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 5),

            // Quick Actions Grid
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 3,
                mainAxisSpacing: 15,
                childAspectRatio: 2.0,
              ),
              itemCount: actions.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    splashColor: Colors.redAccent.withOpacity(0.2),
                    onTap: () {
                      switch (index) {
                        case 0:
                          Navigator.pushNamed(context, '/request');
                          break;
                        case 1:
                          Navigator.pushNamed(context, "/showMap");
                        case 2:
                          Navigator.pushNamed(context, '/search');
                        case 3:
                          Navigator.pushNamed(context, '/helpline');
                      }
                    },
                    child: Container(
                      height: 80,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 2,
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Image.asset(actions[index]['icon']!, width: 50),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              actions[index]['title']!,
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            // Accept Requests Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Accept Request",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Requests List
            bloodRequest == null
                ? Center(
                  child: Text(
                    "No request",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                )
                : isLoading
                ? Center(child: CircularProgressIndicator())
                : Column(
                  children:
                      bloodRequest!.map<Widget>((request) {
                        final requestId = request['_id'];
                        final donors =
                            request['matchedDonors'] as List<dynamic>;
                        print(donors);

                        return Column(
                          children:
                              donors.map<Widget>((donor) {
                                return Card(
                                  elevation: 5,
                                  child: Container(
                                    margin: EdgeInsets.only(
                                      left: 10,
                                      bottom: 10,
                                    ),
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 10),
                                        Row(
                                          children: [
                                            SizedBox(width: 10),
                                            Text(
                                              donor['name'],
                                              style: GoogleFonts.poppins(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Spacer(),
                                            ElevatedButton(
                                              onPressed: () {
                                                apiservices.call();
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.redAccent,
                                                elevation: 3,
                                                maximumSize: Size(130, 55),
                                              ),
                                              child: Text(
                                                "Contact",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w300,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10),
                                        // Text(
                                        //   "Request ID: $requestId",
                                        //   style: GoogleFonts.poppins(
                                        //     fontSize: 14,
                                        //     fontWeight: FontWeight.w600,
                                        //     color: Colors.grey.shade600,
                                        //   ),
                                        // ),
                                        SizedBox(height: 10),
                                        Row(
                                          children: [
                                            SizedBox(width: 20),
                                            Container(
                                              height: 40,
                                              width: 80,
                                              decoration: BoxDecoration(
                                                color: Colors.blueGrey.shade100,
                                                borderRadius:
                                                    BorderRadius.circular(20),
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
                                                    donor['bloodType'],
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color:
                                                          Colors.grey.shade500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width: 20),
                                            Container(
                                              height: 40,
                                              width: 150,
                                              decoration: BoxDecoration(
                                                color: Colors.blueGrey.shade100,
                                                borderRadius:
                                                    BorderRadius.circular(20),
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
                                                    request['address']['area'],
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color:
                                                          Colors.grey.shade500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10),
                                        ElevatedButton(
                                          onPressed: () async {
                                            print("hii babe");
                                            await apiservices.deleteRequest(
                                              requestId,
                                              context,
                                            );
                                            await fetchData();
                                            setState(() {});
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.redAccent,
                                            elevation: 5,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            minimumSize: Size(
                                              double.infinity,
                                              45,
                                            ),
                                          ),
                                          child:
                                              user.loading
                                                  ? Center(
                                                    child:
                                                        CircularProgressIndicator(),
                                                  )
                                                  : Text(
                                                    "Donation complete",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                        );
                      }).toList(),
                ),
          ],
        ),
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 15, left: 10, right: 15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: WaterDropNavBar(
            waterDropColor: Colors.redAccent,
            inactiveIconColor: Colors.black38,
            iconSize: 40,
            backgroundColor: Color(0xFFFAFAFA),
            barItems: [
              BarItem(
                filledIcon: Icons.home,
                outlinedIcon: Icons.home_outlined,
              ),
              BarItem(
                filledIcon: Icons.person,
                outlinedIcon: Icons.person_2_outlined,
              ),
              BarItem(
                filledIcon: Icons.logout,
                outlinedIcon: Icons.logout_outlined,
              ),
            ],
            selectedIndex: selectedIndex,
            onItemSelected: _onTap,
          ),
        ),
      ),
    );
  }
}
