import 'package:weather_app/services/location.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkHelper {
  NetworkHelper(this.url);

  final String url;

  Future getData() async {
    http.Response response = await http.get(Uri.parse(url));

     
    if (response.statusCode == 200) {
      
      String data = response.body;
       var decodedData = jsonDecode(data);
      return jsonDecode(data);
      
    } else {
      print(response.statusCode);
    }
  }
}