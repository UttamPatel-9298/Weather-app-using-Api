import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
      title: 'Universities App',
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List universities = [];
  bool isLoading = true;

  Future<void> fetchUniversities() async {
    final url = Uri.parse(
      "http://universities.hipolabs.com/search?country=India",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      setState(() {
        universities = json.decode(response.body);
        isLoading = false;
      }); 
    } else {
      setState(() {
        isLoading = false;
      });
      throw Exception("Failed to load data");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUniversities();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Universities in India',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.deepOrange,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: universities.length,
              itemBuilder: (context, index) {
                final uni = universities[index];
                return ListTile(
                  leading: Icon(Icons.school, color: Colors.deepOrange),
                  title: Text(uni["name"] ?? "Unknown"),
                  subtitle: Text(
                    uni["web_pages"] != null
                        ? uni["web_pages"][0]
                        : "No website",
                  ),
                );
              },
            ),
    );
  }
}
