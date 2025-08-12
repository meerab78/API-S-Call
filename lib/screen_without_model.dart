// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:list_data_api/api_services.dart';

class ScreenWithoutModel extends StatefulWidget {
  const ScreenWithoutModel({super.key});

  @override
  State<ScreenWithoutModel> createState() => _ScreenWithoutModelState();
}

class _ScreenWithoutModelState extends State<ScreenWithoutModel> {
  bool isReady = false;
  List<dynamic> postlist = [];

  Future<void> _getPost() async {
    setState(() {
      isReady = true;
    });
    try {
      final value = await ApiServices().getPostWithoutModel();
      setState(() {
        postlist = value;
        isReady = false;
      });
    } catch (error) {
      setState(() {
        isReady = false;
      });
      print('Error fetching posts: $error');
    }
  }

  @override
  void initState() {
    super.initState();
    _getPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Post Without Model'),
        backgroundColor: const Color.fromARGB(255, 166, 148, 196),
      ),
      body: isReady
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: postlist.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(postlist[index]['id'].toString()),
                    ),
                    title: Text(postlist[index]['title'] ?? 'No Title'),
                    subtitle: Text(postlist[index]['body'] ?? 'No Body'),
                  ),
                );
              },
            ),
    );
  }
}
