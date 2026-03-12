import 'package:flutter/material.dart';

class Bookmark extends StatefulWidget {
  const Bookmark({super.key});

  @override
  State<Bookmark> createState() => _BookmarkState();
}

class _BookmarkState extends State<Bookmark> {
  bool isBookmarked = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withOpacity(0.4),
      ),
      child: IconButton(
        onPressed: () {
          setState(() {
            isBookmarked = !isBookmarked;
          });
        },
        icon: Icon(
          isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
          color: Colors.white,
          size: 25,
        ),
      ),
    );
  }
}
