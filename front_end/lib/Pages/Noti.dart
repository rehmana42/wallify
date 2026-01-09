import 'package:flutter/material.dart';
import 'package:front_end/Provider/userProvider.dart';
import 'package:front_end/data/services/ApiServices.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Noti extends StatefulWidget {
  const Noti({super.key});

  @override
  State<Noti> createState() => _NotiState();
}

class _NotiState extends State<Noti> {
  Apiservices apiservices = Apiservices();
  List<dynamic>? allRequest;

  @override
  void initState() {
    super.initState();
    fetchNotification();
  }

  Future<void> fetchNotification() async {
    var notification = await apiservices.getNotification(context);
    setState(() {
      allRequest = notification;
      print(allRequest);
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<Userprovider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        shadowColor: Colors.black.withOpacity(0.5),
        centerTitle: true,
        title: Text(
          "Notification",
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body:
          user.loading
              ? Center(child: CircularProgressIndicator())
              : (allRequest == null || allRequest!.isEmpty)
              ? Center(
                child: Text(
                  "Empty",
                  style: GoogleFonts.poppins(
                    fontSize: 23,
                    fontWeight: FontWeight.w100,
                  ),
                ),
              )
              : ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 20),
                itemCount: allRequest!.length,
                itemBuilder: (context, index) {
                  final requestItem = allRequest![index];
                  final request = requestItem?['request'] ?? {};
                  final address = request['address'] ?? {};
                  final bloodType = request['bloodType'] ?? "";
                  final urgency = request['urgency'] ?? "";
                  final city = address['city'] ?? "";

                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Urgent Blood Required',
                            style: GoogleFonts.poppins(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "Blood Type: ",
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                bloodType,
                                style: GoogleFonts.poppins(fontSize: 15),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "Urgency: ",
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                urgency,
                                style: GoogleFonts.poppins(fontSize: 15),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "City: ",
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                city,
                                style: GoogleFonts.poppins(fontSize: 15),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          request["status"] == "Accepted"
                              ? Text(
                                "User will contact you soon",
                                style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w100,
                                ),
                              )
                              : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      apiservices.accept(
                                        request['_id'],
                                        context,
                                      );
                                      fetchNotification();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      elevation: 5,
                                      backgroundColor: Colors.green,
                                      maximumSize: Size(140, 50),
                                    ),
                                    child: Text(
                                      "Accept",
                                      style: GoogleFonts.poppins(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      apiservices.DRequest(
                                        request['_id'],
                                        context,
                                      );
                                      fetchNotification();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      elevation: 5,
                                      backgroundColor: Colors.redAccent,
                                      maximumSize: Size(140, 50),
                                    ),
                                    child: Text(
                                      "Reject",
                                      style: GoogleFonts.poppins(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                        ],
                      ),
                    ),
                  );
                },
              ),
    );
  }
}
