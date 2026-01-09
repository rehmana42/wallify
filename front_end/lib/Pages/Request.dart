import 'package:flutter/material.dart';

import 'package:front_end/Provider/userProvider.dart';

import 'package:front_end/data/services/ApiServices.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Request extends StatefulWidget {
  const Request({super.key});
  @override
  State<StatefulWidget> createState() => RequestState();
}

class RequestState extends State<Request> {
  final Apiservices apiservices = Apiservices();

  String? bloodT;
  String? urgency;
  var home = TextEditingController();
  var area = TextEditingController();
  var city = TextEditingController();
  var pincode = TextEditingController();
  var unit = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<Userprovider>(context, listen: false);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Center(
              child: Text(
                'Request Blood',
                style: GoogleFonts.poppins(
                  color: Colors.redAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 30),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Text(
                'Blood Type',
                style: GoogleFonts.manrope(
                  color: Colors.redAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            SizedBox(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    hintText: "Select Blood Type ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black12),
                    ),
                  ),
                  items:
                      ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    setState(() {
                      bloodT = value;
                      print(bloodT);
                    });
                  },
                ),
              ),
            ),

            //urgency
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Text(
                'Urgency',
                style: GoogleFonts.manrope(
                  fontSize: 18,
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            SizedBox(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    hintText: "Select Urgency ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black12),
                    ),
                  ),
                  items:
                      ["low", "medium", "high"]
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    setState(() {
                      urgency = value;
                      print(urgency);
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Text(
                'Enter Blood Unit',
                style: GoogleFonts.manrope(
                  fontSize: 18,
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(
              height: 55,
              width: 350,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                //phone number
                child: TextField(
                  controller: unit,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "1 unit ",
                    hintStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.black12),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      child: Text(
                        'house',
                        style: GoogleFonts.manrope(
                          color: Colors.redAccent,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 55,
                      width: 180,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        //phone number
                        child: TextField(
                          controller: home,
                          decoration: InputDecoration(
                            hintText: "imaat Manzil",
                            hintStyle: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.black12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      child: Text(
                        'area',
                        style: GoogleFonts.manrope(
                          color: Colors.redAccent,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 55,
                      width: 160,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 7),
                        //area
                        child: TextField(
                          controller: area,
                          decoration: InputDecoration(
                            hintText: "papa ka naka ",
                            hintStyle: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.black12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 5),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      child: Text(
                        'City',
                        style: GoogleFonts.manrope(
                          color: Colors.redAccent,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 55,
                      width: 180,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        //City
                        child: TextField(
                          controller: city,
                          decoration: InputDecoration(
                            hintText: "Thane",
                            hintStyle: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.black12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      child: Text(
                        'Pincode',
                        style: GoogleFonts.manrope(
                          color: Colors.redAccent,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 55,
                      width: 160,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 7),
                        //area
                        child: TextField(
                          controller: pincode,
                          decoration: InputDecoration(
                            hintText: "4000345 ",
                            hintStyle: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.black12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              height: 55,
              width: 250,
              margin: EdgeInsets.only(left: 40),
              child: ElevatedButton(
                onPressed: () {
                  apiservices.sendRequest(
                    bloodT.toString(),
                    urgency.toString(),
                    home.text.toString(),
                    city.text.toString(),
                    area.text.toString(),
                    pincode.text.toString(),
                    int.parse(unit.text.toString()),
                    context,
                  );
                },
                style: ElevatedButton.styleFrom(
                  elevation: 20,
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                child: Text(
                  user.loading ? "Loading...." : "Submit response",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
