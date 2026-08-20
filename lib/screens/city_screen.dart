import 'package:flutter/material.dart';

class CityScreen extends StatefulWidget {
  const CityScreen({super.key});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  String cityName = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text('Choose City', style: TextStyle(color: Colors.white)),

        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Container(
        constraints: const BoxConstraints.expand(),

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/2.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                TextField(
                  style: const TextStyle(color: Colors.white, fontSize: 25),

                  decoration: InputDecoration(
                    hintText: 'Enter city name',

                    hintStyle: const TextStyle(color: Colors.white70),

                    filled: true,
                    fillColor: Colors.black26,

                    prefixIcon: const Icon(
                      Icons.location_city,
                      color: Colors.white,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.white),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.white,
                        width: 2,
                      ),
                    ),
                  ),

                  onChanged: (value) {
                    cityName = value;
                  },
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    if (cityName.isNotEmpty) {
                      Navigator.pop(context, cityName);
                    }
                  },

                  child: const Padding(
                    padding: EdgeInsets.all(15.0),

                    child: Text('Get Weather', style: TextStyle(fontSize: 20)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
