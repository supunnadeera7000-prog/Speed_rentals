import 'package:flutter/material.dart';

class CarFilterPage extends StatefulWidget {
  const CarFilterPage({super.key});

  @override
  State<CarFilterPage> createState() => _CarFilterPageState();
}

class _CarFilterPageState extends State<CarFilterPage> {
  String? carType;
  String? fuelType;
  String? acType;      // "AC" or "Non AC"
  String? gearType;    // "Auto" or "Manual"
  int passengers = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(33, 150, 243, 1),
        centerTitle: true,
        title: const Text("Car Filter"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Car Type
            const Text("Car Type", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...["Sedan", "Hatchback", "SUV", "Coupe", "Station Wagon", "Pickup Truck"]
                .map((type) => RadioListTile<String>(
                      title: Text(type),
                      value: type,
                      groupValue: carType,
                      onChanged: (value) => setState(() => carType = value),
                    ))
                ,
            const Divider(),

            // Fuel Type
            const Text("Fuel Type", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...["Petrol", "Diesel"]
                .map((fuel) => RadioListTile<String>(
                      title: Text(fuel),
                      value: fuel,
                      groupValue: fuelType,
                      onChanged: (value) => setState(() => fuelType = value),
                    ))
                ,
            const Divider(),

            // Passengers
            const Text("Passengers", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            DropdownButton<int>(
              value: passengers,
              isExpanded: true,
              items: List.generate(7, (index) {
                int count = index + 1;
                return DropdownMenuItem(
                  value: count,
                  child: Text("$count Passenger${count > 1 ? 's' : ''}"),
                );
              }),
              onChanged: (value) => setState(() => passengers = value!),
            ),
            const Divider(),

            // AC
            const Text("AC", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...["AC", "Non AC"]
                .map((ac) => RadioListTile<String>(
                      title: Text(ac),
                      value: ac,
                      groupValue: acType,
                      onChanged: (value) => setState(() => acType = value),
                    ))
                ,
            const Divider(),

            // Gear Type
            const Text("Gear Type", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...["Auto", "Manual"]
                .map((gear) => RadioListTile<String>(
                      title: Text(gear),
                      value: gear,
                      groupValue: gearType,
                      onChanged: (value) => setState(() => gearType = value),
                    ))
                ,

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(33, 150, 243, 1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  // Return selected filter values as a Map
                  Navigator.pop(context, {
                    'carType': carType,
                    'fuelType': fuelType,
                    'acType': acType,
                    'gearType': gearType,
                    'passengers': passengers,
                  });
                },
                child: const Text("Filter", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}