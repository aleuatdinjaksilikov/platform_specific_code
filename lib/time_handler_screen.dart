
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TimeHandlerScreen extends StatefulWidget {
  const TimeHandlerScreen({super.key});

  @override
  State<TimeHandlerScreen> createState() => _TimeHandlerScreenState();
}

class _TimeHandlerScreenState extends State<TimeHandlerScreen> {
  static const eventChannel = EventChannel('timeHandlerEvent');

  Stream<String> streamTimeFromNative(){
    return eventChannel
        .receiveBroadcastStream().map((event)=>event.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Time Handler Screen'),),
      body: StreamBuilder(
          stream: streamTimeFromNative(),
          builder: (context, snapshot){
            if(snapshot.hasData){
              return Center(child: Text(snapshot.data.toString()));
            }else{
              return Center(child: CircularProgressIndicator());
            }
          }
      )
    );
  }
}
