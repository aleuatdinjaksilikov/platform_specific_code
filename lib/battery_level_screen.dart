
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class BatteryLevelScreen extends StatefulWidget {
  const BatteryLevelScreen({super.key});

  @override
  State<BatteryLevelScreen> createState() => _BatteryLevelScreenState();
}

class _BatteryLevelScreenState extends State<BatteryLevelScreen> {
  static const platform = MethodChannel('uz.aleuatdinjaksilikov.app/battery');

  String _batteryLevel = 'Unknown battery level.';

  Future<void> _getBatteryLevel() async{
    String batteryLevel;
    try{
      final result = await platform.invokeMethod<int>('getBatteryLevel');
      batteryLevel = 'Battery level at $result % .';
    } on PlatformException catch(e){
      batteryLevel = "Failed to get battery level: '${e.message}'.";
    }
    setState(() {
      _batteryLevel = batteryLevel;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Battery Level Screen'),),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(_batteryLevel, style: TextStyle(fontSize: 20),),
            SizedBox(height: 15,),
            ElevatedButton(onPressed: _getBatteryLevel, child: Icon(Icons.refresh_outlined))
          ],
        ),
      ),
    );
  }
}
