import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../Api Services/Api Header/api_header.dart';

class NetworkImageWiget extends StatelessWidget {
  final String image;
  double height = 20;
  double width = 20;
  NetworkImageWiget(
      {super.key, required this.image, this.height = 50, this.width = 50});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: image,
      httpHeaders: ApiHeaders.apiHeaders,
      height: height,
      errorWidget: (context, url, error) => Image.asset(
        "assets/icons/no_photo_available.jpeg",
      ),
    );
  }
}
