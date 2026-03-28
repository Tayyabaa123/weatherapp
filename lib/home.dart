import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weatherapp/theme_provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Consumer<ThemeProvider>(
              builder: (context, themeProvider, child) {
                return Switch(
                  activeColor: Colors.white,
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: Colors.transparent,
                  thumbColor: MaterialStatePropertyAll(Colors.orange),
                  thumbIcon: MaterialStatePropertyAll(
                    themeProvider.isSelected
                        ? Icon(Icons.nights_stay)
                        : Icon(Icons.sunny),
                  ),
                  value: themeProvider.isSelected,
                  onChanged: (value) {
                    themeProvider.toggleTheme();
                  },
                );
              },
            ),
          ),
        ],
      ),
      body: Container(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 50),
              Text(
                'Pakistan',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 50),
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, child) {
                  return Icon(
                      themeProvider.isSelected ? Icons.nights_stay : Icons.sunny,
                      size: 300, color: Colors.orange);
                },
              ),
              SizedBox(height: 30),
              Text('20c', style: TextStyle(fontSize: 30)),
              Text(
                'Good Morning',
                style: TextStyle(fontSize: 20, color: Colors.grey.shade500),
              ),
              Text(
                'Hello',
                style: TextStyle(fontSize: 20, color: Colors.grey.shade600),
              ),

              SizedBox(height: 50),
              SizedBox(width: 50, child: Divider(thickness: 3)),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.wb_twighlight),
                        Text('SUNRISE'),
                        Text('7AM'),
                      ],
                    ),
                    SizedBox(
                      height: 50,
                      child: VerticalDivider(thickness: 3, color: Colors.black),
                    ),
                    Column(
                      children: [
                        Icon(Icons.wb_twighlight),
                        Text('SUNRISE'),
                        Text('7:00'),
                      ],
                    ),
                    SizedBox(
                      height: 50,
                      child: VerticalDivider(thickness: 3, color: Colors.black),
                    ),
                    Column(
                      children: [
                        Icon(Icons.thermostat),
                        Text('TEMPERATURE'),
                        Text('23'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
