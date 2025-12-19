import 'package:flutter/material.dart';

class NetworkImageWidget extends StatelessWidget {
  final String url;
  final String backgroundSize; // 'cover' або 'contain'
  final double width;
  final double height;

  const NetworkImageWidget({
    Key? key,
    required this.url,
    this.backgroundSize = 'cover',
    required this.width,
    required this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    BoxFit fit;

    // Визначаємо BoxFit на основі параметру backgroundSize
    if (backgroundSize == 'cover') {
      fit = BoxFit.cover;
    } else {
      fit = BoxFit.contain;
    }

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(url),
          fit: fit,
        ),
      ),
    );
  }
}
