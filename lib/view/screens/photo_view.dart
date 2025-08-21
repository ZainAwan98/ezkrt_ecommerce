import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:sizer/sizer.dart';

class PhotoViewMessage extends StatefulWidget {
  final String url;
  const PhotoViewMessage({super.key, required this.url});

  @override
  State<PhotoViewMessage> createState() => _PhotoViewMessageState();
}

class _PhotoViewMessageState extends State<PhotoViewMessage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SizedBox(
            height: 100.h,
            child: PhotoView(
              imageProvider: NetworkImage(widget.url),
              initialScale: PhotoViewComputedScale.contained,
              minScale: PhotoViewComputedScale.contained * 0.8,
              maxScale: PhotoViewComputedScale.covered * 2,
              // minScale: 0.5,
            ),
          ),
          Positioned(
            right: 10,
            top: 60,
            child: SizedBox(
              height: 5.h,
              child: Padding(
                padding: EdgeInsets.only(right: 3.w),
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: const CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: Icon(
                      Icons.close,
                      // color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailPhotoView extends StatefulWidget {
  final List images;
  int currentIndex;
  DetailPhotoView(
      {super.key, required this.images, required this.currentIndex});

  @override
  State<DetailPhotoView> createState() => _DetailPhotoViewState();
}

class _DetailPhotoViewState extends State<DetailPhotoView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SizedBox(
            height: 100.h,
            child: PhotoViewGallery.builder(
              builder: (context, index) {
                return PhotoViewGalleryPageOptions(
                  imageProvider: NetworkImage(widget.images[index]),
                  initialScale: PhotoViewComputedScale.contained,
                  minScale: PhotoViewComputedScale.contained * 0.8,
                  maxScale: PhotoViewComputedScale.covered * 2,
                  heroAttributes: PhotoViewHeroAttributes(tag: index),
                );
              },
              itemCount: widget.images.length,
              onPageChanged: (index) {
                setState(() {});
              },
              scrollPhysics: const BouncingScrollPhysics(),
            ),
          ),
          Positioned(
            right: 10,
            top: 60,
            child: SizedBox(
              height: 5.h,
              child: Padding(
                padding: EdgeInsets.only(right: 3.w),
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: const CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: Icon(
                      Icons.close,
                      // color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
