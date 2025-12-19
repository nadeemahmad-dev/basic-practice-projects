import 'package:flutter/material.dart';
import 'package:project_1/utils/style.dart';

class FullCoverageScreen extends StatefulWidget {
  
  const FullCoverageScreen({super.key,});

  @override
  State<FullCoverageScreen> createState() => _FullCoverageScreenState();
}

class _FullCoverageScreenState extends State<FullCoverageScreen> {
  ScrollController _scrollController = ScrollController();
  bool _isAppBarExpanded = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 100 && !_isAppBarExpanded) {
        setState(() {
          _isAppBarExpanded = true;
        });
      } else if (_scrollController.offset <= 100 && _isAppBarExpanded) {
        setState(() {
          _isAppBarExpanded = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                expandedHeight: 200.0,
                floating: false,
                pinned: true,
                elevation: 0, // No shadow at all
                backgroundColor: Colors.transparent, // Transparent background in all states
                centerTitle: true,
                title: Text(
                  _isAppBarExpanded ? "New Title" : "Initial Title",
                  style: TextStyle(
                    color: Colors.black, // Keep title visible
                  ),
                ),
                leading: _isAppBarExpanded
                    ? IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.black), // Back button with color
                        onPressed: () {
                          Navigator.pop(context); // Navigate back when pressed
                        },
                      )
                    : null, // Show back button when scrolled
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(
                    'https://placekitten.com/800/400',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return Expanded(
                      flex: 1,
                      child: SafeArea(
                        child: ListTile(
                          title: Text("Item #$index"),
                        ),
                      ),
                    );
                  },
                  childCount: 50, // Adjust the number of list items
                ),
              ),
            ],
          ),
          Positioned(
            top: kToolbarHeight, // Exact height below the AppBar title
            left: 0,
            right: 0,
            child: Divider(
              color: Colors.black,
              height: 1,
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}