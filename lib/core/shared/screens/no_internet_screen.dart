import 'package:flutter/material.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.wifi_off, size: 100),
            Text("No Internet"),
            Text("Please check your internet connection"),
          ],
        ),
      ),
    );
  }
}
