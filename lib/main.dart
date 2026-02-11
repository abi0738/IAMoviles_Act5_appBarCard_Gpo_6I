import 'package:flutter/material.dart';

void main() => runApp(const AppBaile());

class AppBaile extends StatelessWidget {
  const AppBaile({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Baile',
      home: Baile(),
    );
  }
} // fin clase AppBaile

class Baile extends StatelessWidget {
  const Baile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Baile Ashley",
          style: TextStyle(color: Colors.white), // Texto blanco
        ),
        backgroundColor: const Color.fromARGB(255, 96, 33, 243),
        iconTheme: const IconThemeData(
          color: Colors.white, // Íconos blancos
        ),
        actions: const [
          Icon(Icons.access_time_sharp),
          SizedBox(width: 10),
          Icon(Icons.access_alarms_outlined),
          SizedBox(width: 10),
        ],
      ),

      drawer: const Drawer(),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 320,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(255, 96, 33, 243),
                    Color.fromARGB(255, 145, 100, 250),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: const [
                  // Imagen en blanco y negro
                  ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      Colors.grey,
                      BlendMode.saturation,
                    ),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(
                        'https://raw.githubusercontent.com/abi0738/IAMoviles_Act5_appBarCard_Gpo_6I/815c4970f4243c29c7c7b82b02113eeafb199c51/ashley.jpg',
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Ashley",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "usuario baile",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} // fin clase Baile
