import 'package:flutter/material.dart';
import 'network_image_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Pract8',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Network Image Widget Example'),
        ),
        body: Center(
          child: NetworkImageWidget(
            url: 'https://picsum.photos/200/300',
            backgroundSize: 'cover', // або 'contain'
            width: 200,
            height: 300,
          ),
        ),
      ),
    );
  }
}
