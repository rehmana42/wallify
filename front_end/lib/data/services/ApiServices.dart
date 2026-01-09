import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:front_end/Provider/userProvider.dart';
import 'package:front_end/Widget/Toast.dart';
import 'package:front_end/core/constants/api.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

class Apiservices {
  Toast toast = Toast();

  Future<void> LoginUser(
    String email,
    String password,
    BuildContext context,
  ) async {
    print(api.baseUrl);
    final url = Uri.parse('${api.baseUrl}/user/api/login/');

    try {
      print(email);
      print(password);

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );
      print(response.body);
      var data = jsonDecode(response.body);
      print(data);
      if (data['success'] == true) {
        print(data['token']);
        final user = Provider.of<Userprovider>(context, listen: false);
        user.setToken(data['token']);
        Navigator.pushNamed(context, '/Home');
      } else {
        print(data['success']);
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> Register(
    String name,
    String email,
    String pass,
    BuildContext context,
  ) async {
    final user = Provider.of<Userprovider>(context, listen: false);
    final url = Uri.parse('${api.baseUrl}/user/api/registor/');

    try {
      user.setLoading(true);
      print("hii");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"name": name, "email": email, "password": pass}),
      );
      print(response);

      var data = jsonDecode(response.body);
      print(data['success']);
      if (data['success'] == true) {
        print(data['token']);
        user.setToken(data['token']);
        Navigator.pushReplacementNamed(context, '/profile');
      } else {
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
      }
    } catch (e) {
      print(e);
    } finally {
      user.setLoading(false);
    }
  }

  //set profile

  Future<void> setProfile(
    String? phone,
    String? role,
    String? availability,
    String? bloodT,
    String? home,
    String? area,
    String? city,
    String? pincode,
    BuildContext context,
  ) async {
    print(api.baseUrl);
    final url = Uri.parse('${api.baseUrl}/user/api/update');
    final user = Provider.of<Userprovider>(context, listen: false);
    await user.getToken();
    // print('this is token : ${user.token}');
    try {
      user.setLoading(true);
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json", "token": "${user.token}"},
        body: jsonEncode({
          "phone": phone,
          "role": role,
          "bloodT": bloodT,
          "home": home,
          "area": area,
          "city": city,
          "pincode": pincode,
          "availability": availability,
        }),
      );
      var data = jsonDecode(response.body);
      // print(data['success']);
      if (data['success'] == true) {
        Navigator.pushReplacementNamed(context, '/Home');
      } else {
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
        print('thia is success ${data["error"]}');
      }
    } catch (e) {
      print(e);
    } finally {
      user.setLoading(false);
    }
  }

  //blood request api

  Future<void> sendRequest(
    String? bloodT,
    String? urgency,
    String? home,
    String? area,
    String? city,
    String? pincode,
    int? unit,
    BuildContext context,
  ) async {
    final user = Provider.of<Userprovider>(context, listen: false);
    try {
      user.getToken();
      user.setLoading(true);
      final url = Uri.parse('${api.baseUrl}/request/api/sendrequest/');

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json", "token": "${user.token}"},
        body: jsonEncode({
          "bloodT": bloodT,
          "urgency": urgency,
          "home": home,
          "area": area,
          "city": city,
          "pincode": pincode,
          "unit": unit,
        }),
      );

      final data = jsonDecode(response.body);
      if (data["success"] == true) {
        toast.show(
          data['msg'],
          Icon(Icons.check_circle),
          Colors.redAccent,
          context,
        );
      } else {
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
      }
    } catch (e) {
      print(e);
    } finally {
      user.setLoading(false);
    }
  }

  Future<List<dynamic>?> getNotification(BuildContext context) async {
    final user = Provider.of<Userprovider>(context, listen: false);
    var allRequest;
    try {
      user.getToken();
      user.setLoading(true);
      final url = Uri.parse('${api.baseUrl}/request/api/getnotification/');
      final response = await http.get(
        url,
        headers: {"Content-Type": "application/json", "token": '${user.token}'},
      );
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        allRequest = data['allRequest'];

        return allRequest;
      } else {
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    } finally {
      user.setLoading(false);
    }
  }

  Future<void> accept(String? id, BuildContext context) async {
    final user = Provider.of<Userprovider>(context, listen: false);
    try {
      user.setLoading(true);
      user.getToken();
      final url = Uri.parse('${api.baseUrl}/request/api/accept');
      final response = await http.post(
        url,
        headers: {'Content-Type': "application/json", "token": "${user.token}"},
        body: jsonEncode({"id": id}),
      );

      final data = jsonDecode(response.body);
      if (data['success']) {
        print(data['request']);
      } else {
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
      }
    } catch (e) {
      print(e);
    } finally {
      user.setLoading(false);
    }
  }

  Future<List<dynamic>?> allrequest(BuildContext context) async {
    final user = Provider.of<Userprovider>(context, listen: false);
    try {
      // user.setLoading(true);
      user.getToken();
      final url = Uri.parse('${api.baseUrl}/request/api/allrequest/');
      final response = await http.get(
        url,
        headers: {"Content-Type": "application/json", "token": "${user.token}"},
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        return data['request'];
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    } finally {
      // user.setLoading(false);
    }
  }

  // for call
  void call() async {
    final url = 'tel:+917208757995';
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      print("Cannot launch dialer");
    }
  }

  //delete request

  Future<void> deleteRequest(String? id, BuildContext context) async {
    final url = Uri.parse('${api.baseUrl}/request/api/delete/');
    final user = Provider.of<Userprovider>(context, listen: false);
    user.getToken();
    try {
      user.setLoading(true);
      print(id);
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json", "token": "${user.token}"},
        body: jsonEncode({"id": id}),
      );

      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        toast.show(data['msg'], Icon(Icons.error), Colors.green, context);
      } else {
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
      }
    } catch (e) {
      print(e);
    } finally {
      user.setLoading(false);
    }
  }

  //delete request

  Future<void> DRequest(String? id, BuildContext context) async {
    final url = Uri.parse('${api.baseUrl}/request/api/deleteNotification/');
    final user = Provider.of<Userprovider>(context, listen: false);
    user.getToken();
    try {
      user.setLoading(true);
      print(id);
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json", "token": "${user.token}"},
        body: jsonEncode({"id": id}),
      );

      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        toast.show(
          data['delete successfull`y'],
          Icon(Icons.error),
          Colors.green,
          context,
        );
      } else {
        toast.show(data['error'], Icon(Icons.error), Colors.redAccent, context);
      }
    } catch (e) {
      print(e);
    } finally {
      user.setLoading(false);
    }
  }

  //get user profile

  Future<dynamic> getProfile(BuildContext context) async {
    final url = Uri.parse('${api.baseUrl}/user/api/getprofile/');
    final user = Provider.of<Userprovider>(context, listen: false);
    try {
      user.setLoading(true);
      final response = await http.get(
        url,
        headers: {"Content-Type": "application/json", "token": '${user.token}'},
      );
      final data = jsonDecode(response.body);
      // print(data['user']);
      if (data['success'] == true) {
        // print(data['user']);
        return data['user'];
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    } finally {
      user.setLoading(false);
    }
  }
}
