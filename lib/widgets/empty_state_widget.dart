import 'package:flutter/material.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.timer_off, size: 60, color: Colors.grey),
          SizedBox(height: 16),
          Text('No time entries yet', style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
