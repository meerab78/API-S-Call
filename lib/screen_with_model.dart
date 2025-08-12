import 'package:flutter/material.dart';
import 'package:list_data_api/api_services.dart';
import 'package:list_data_api/post_model.dart';

class ScreenWithModel extends StatefulWidget {
  const ScreenWithModel({super.key});

  @override
  State<ScreenWithModel> createState() => _ScreenWithModelState();
}

class _ScreenWithModelState extends State<ScreenWithModel> {
  bool isReady = false;
  List<PostModel> postModel = [];

  _getPost() {
    setState(() {
      isReady = true;
    });
    ApiServices().getPostWithModel().then((value) {
      setState(() {
        postModel = value!;
        isReady = false;
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _getPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post Model')),
      body: isReady
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: postModel.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(postModel[index].title.toString()),
                    subtitle: Text(postModel[index].body.toString()),
                    iconColor: Colors.blue,
                  ),
                );
              },
            ),
    );
  }
}
