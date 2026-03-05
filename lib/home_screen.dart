
import 'package:flutter/material.dart';
import 'package:platform_specific_code/battery_level_screen.dart';
import 'package:platform_specific_code/time_handler_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen'),),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=> BatteryLevelScreen()));
            }, child: Text('Battery Level(MethodChannel')),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=> TimeHandlerScreen()));
            }, child: Text('Time Handled(EventChannel'))
          ],
        ),
      ),
    );
  }
}
