import 'package:flutter/material.dart';

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 20.0,
                    color: Colors.teal,
                    child: Text('Hello'),
                  ),
                ),
                Flexible(
                  child: Container(
                    height: 20.0,
                    color: Colors.orange,
                    child: Text('Hello World'),
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Flexible(
                  flex: 4,
                  child: Container(
                    height: 20.0,
                    color: Colors.teal,
                    child: Text('Hello'),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 20.0,
                    color: Colors.orange,
                    child: Text('Hello World'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
