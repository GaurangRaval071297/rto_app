import 'package:flutter/material.dart';

class QuestionBankScreen extends StatelessWidget {
  // List of traffic signs
  final List<Map<String, String>> trafficSigns = [

    {
      'sign': 'Stop Sign',
      'description': 'A red octagonal sign indicating that vehicles must stop and give way to other traffic.',
      'image': 'assets/stop_sign.jpg',
    },
    {
      'sign': 'Yield Sign',
      'description': 'A triangular sign indicating that vehicles should slow down or stop to give way to other vehicles.',
      'image': 'assets/yield_sign.jpg',
    },
    {
      'sign': 'Speed Limit 30',
      'description': 'A round sign indicating the maximum speed of 30 km/h on a particular road.',
      'image': 'assets/speed_limit_30.jpg',
    },
    {
      'sign': 'Speed Limit 50',
      'description': 'A round sign indicating the maximum speed of 50 km/h on a particular road.',
      'image': 'assets/speed_limit_50.png',
    },
    {
      'sign': 'Pedestrian Crossing',
      'description': 'A sign indicating a pedestrian crossing area for safety.',
      'image': 'assets/children_crossing.png',
    },
    {
      'sign': 'No Parking',
      'description': 'A sign indicating that parking is not allowed in this area.',
      'image': 'assets/no_parking.png',
    },
    {
      'sign': 'No U-Turn',
      'description': 'A sign indicating that U-turns are not permitted.',
      'image': 'assets/no_u_turn.png',
    },
    {
      'sign': 'One Way',
      'description': 'A sign indicating that traffic must move in one direction only.',
      'image': 'assets/one_way.png',
    },
    {
      'sign': 'Roundabout',
      'description': 'A sign indicating a roundabout ahead where traffic flows in a circular motion.',
      'image': 'assets/roundabout.png',
    },
    {
      'sign': 'No Entry',
      'description': 'A red circular sign indicating that entry is prohibited.',
      'image': 'assets/no_entry.png',
    },
    {
      'sign': 'Slippery Road',
      'description': 'A sign warning that the road may be slippery due to weather conditions.',
      'image': 'assets/slippery_floor_sign.png',
    },
    {
      'sign': 'School Zone',
      'description': 'A sign indicating that a school zone is ahead, requiring caution and reduced speed.',
      'image': 'assets/school.png',
    },
    {
      'sign': 'Railroad Crossing',
      'description': 'A sign indicating the presence of a railroad crossing ahead.',
      'image': 'assets/railroad_crossing.png',
    },
    {
      'sign': 'Sharp Curve Ahead',
      'description': 'A sign warning of a sharp curve or bend in the road ahead.',
      'image': 'assets/sharp_curve_ahead.jpg',
    },
    {
      'sign': 'Dangerous Hill',
      'description': 'A sign indicating a steep incline or dangerous hill ahead.',
      'image': 'assets/hill.jpg',
    },
    {
      'sign': 'Falling Rocks',
      'description': 'A sign warning of potential falling rocks or debris on the road.',
      'image': 'assets/Falling Rocks.png',
    },
    {
      'sign': 'Animal Crossing',
      'description': 'A sign warning that animals might be crossing the road.',
      'image': 'assets/Animal Crossing.png',
    },
    {
      'sign': 'Parking',
      'description': 'A sign indicating a parking area where vehicles can be parked.',
      'image': 'assets/parking.jpg',
    },
    {
      'sign': 'No Overtaking',
      'description': 'A sign indicating that overtaking or passing other vehicles is not allowed.',
      'image': 'assets/no_overtaking_sign.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Traffic Signs"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: trafficSigns.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      trafficSigns[index]['image']!,
                      height: 150,
                      width: 150,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(child: Icon(Icons.error));
                      },
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    trafficSigns[index]['sign']!,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    trafficSigns[index]['description']!,
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
