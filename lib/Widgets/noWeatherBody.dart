import 'package:flutter/material.dart';

class noWeatherBody extends StatelessWidget {
  const noWeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("There is no weather 😔 start ",
            style: TextStyle(
              fontSize: 25,
            ),),
            Text("searching now 🔍",
            style: TextStyle(
              fontSize: 25,
            ),),
          ],
        ),
      )
    );
  }
}
