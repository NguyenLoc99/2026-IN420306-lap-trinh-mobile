import 'package:flutter/material.dart';

class TravelScreen extends StatelessWidget {
  const TravelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_car)),
              Tab(icon: Icon(Icons.directions_train)),
              Tab(icon: Icon(Icons.directions_bike)),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Icon(Icons.directions_car, size: 150),
                Icon(Icons.directions_train, size: 150),
                Icon(Icons.directions_bike, size: 150),
              ],
            ),
          ),
        ],
      ),
    );
  }
}