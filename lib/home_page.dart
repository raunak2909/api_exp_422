import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> mQuotes = [];

  @override
  void initState() {
    super.initState();
    getQuotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: mQuotes.isNotEmpty ? ListView.builder(
        itemCount: mQuotes.length,
          itemBuilder: (_, index){
        return Card(
          child: ListTile(
            title: Text(mQuotes[index]["quote"]),
            subtitle: Text("- ${mQuotes[index]["author"]}"),
          ),
        );
      }) : Center(
        child: Text('No quotes found'),
      ),
    );
  }

  getQuotes() async{

    String url = "https://dummyjson.com/quotes";

    var res = await http.get(Uri.parse(url));

    if(res.statusCode==200){
      var data = jsonDecode(res.body);
      mQuotes = data['quotes'];
      setState(() {

      });
    }

  }
}
