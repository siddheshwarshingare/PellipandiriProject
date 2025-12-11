import 'package:flutter/material.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/blog/bloglistscreen.dart';

class VisitBlogScreen extends StatefulWidget {
  const VisitBlogScreen({super.key});

  @override
  State<VisitBlogScreen> createState() => _VisitBlogScreenState();
}

class _VisitBlogScreenState extends State<VisitBlogScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: PellipandiriAppBar(),
      body: SafeArea(
        child: BlogsListScreen(),
      ),
    );
  }
}
