import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:sg8/widgets/card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: HomePage(),
      theme: ThemeData(fontFamily: 'Montserrat'),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, String>> data = [
    {
      'name': 'Monas',
      'image': 'assets/images/monas.jpg',
      'description': 'Jakarta Iconic Landmark',
      'location': 'Jakarta, Indonesia',
      'price': '20K',
    },
    {
      'name': 'Braga',
      'image': 'assets/images/braga.jpg',
      'description': 'Popular Street in Bandung',
      'location': 'Bandung, Indonesia',
      'price': '15K',
    },
    {
      'name': 'Malioboro',
      'image': 'assets/images/malioboro.png',
      'description': 'Famous Street in Yogyakarta',
      'location': 'Yogyakarta, Indonesia',
      'price': '10K',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 70.0),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, Good Morning! ',
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                      Text(
                        'Noval Adiprasetya',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: HugeIcon(
                      icon: HugeIcons.strokeRoundedNotification01,
                      size: 30,
                    ),
                    onPressed: () {
                      // Handle notification press
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular Destination',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'See All',
                      style: TextStyle(fontSize: 14, color: Colors.blue),
                    ),
                  ),
                ],
              ),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: MainCard(
                      name: item['name']!,
                      image: item['image']!,
                      description: item['description']!,
                      location: item['location']!,
                      price: item['price']!,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
