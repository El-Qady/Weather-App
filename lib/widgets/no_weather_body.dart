import 'package:flutter/material.dart';

class NoWeatherBody extends StatelessWidget {
  const NoWeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        body: SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'No weather found😢',
            style: TextStyle(fontSize: 30),
          ),
          Text('Search for a city😊',
              style: TextStyle(
                fontSize: 25,
              )),
        ],
      ),
    ));
  }
}
