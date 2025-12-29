import 'package:flutter/material.dart';

class ListAnimation extends StatefulWidget {
  const ListAnimation({super.key});

  @override
  State<ListAnimation> createState() => _ListAnimationState();
}

class _ListAnimationState extends State<ListAnimation>
    with SingleTickerProviderStateMixin {
  final int itemCount = 10;
  late AnimationController _controller;
  late List<Animation<Offset>> _slideList;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 3000 ),
    );

    _slideList = List.generate(itemCount, (index) {
      return Tween<Offset>(begin: Offset(-1, 0), end:Offset.zero).animate(CurvedAnimation(parent: _controller, 
      curve: Interval( (index  * (1/itemCount)),  1, curve: Curves.easeInOut)));
    });

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List Animation')),
      body: ListView.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return SlideTransition(
            position: _slideList[index],
            child: ListTile(
              leading: CircleAvatar(child: Text('$index')),
              title: Text('Item Number : $index'),
            ),
          );
        },
      ),
    );
  }
}
