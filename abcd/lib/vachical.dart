import 'package:flutter/material.dart';
import 'bank.dart';
import 'filtter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Vechical extends StatefulWidget {
  final String location;
  final DateTime startDate;
  final DateTime endDate;
  final int totalDays;

  const Vechical({
    super.key,
    required this.location,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
  });

  @override
  State<Vechical> createState() => _VechicalState();
}

class _VechicalState extends State<Vechical> {
  Map<String, dynamic> _filters = {};
  late Stream<QuerySnapshot> _stream;

  Stream<QuerySnapshot> _buildStream() {
    var query = FirebaseFirestore.instance
        .collection('Addcar')
        .where('isRepair', isEqualTo: false);

    if (_filters.containsKey('carType') && _filters['carType'] != null) {
      query = query.where('CarType', isEqualTo: _filters['carType']);
    }
    if (_filters.containsKey('fuelType') && _filters['fuelType'] != null) {
      query = query.where('FuelType', isEqualTo: _filters['fuelType']);
    }
    if (_filters.containsKey('acType') && _filters['acType'] != null) {
      query = query.where('ACType', isEqualTo: _filters['acType']);
    }
    if (_filters.containsKey('gearType') && _filters['gearType'] != null) {
      query = query.where('GearType', isEqualTo: _filters['gearType']);
    }

    return query.snapshots();
  }

  Future<List<String>> _getAlreadyBookedVehicleIds() async {
    try {
      QuerySnapshot bookingSnapshot = await FirebaseFirestore.instance
          .collection('Bookings')
          .where('startDate', isLessThanOrEqualTo: Timestamp.fromDate(widget.endDate))
          .get();

      List<String> bookedVehicleNumbers = [];

      for (var doc in bookingSnapshot.docs) {
        var data = doc.data() as Map<String, dynamic>;
        if (data['status'] == 'cancelled' || data['paymentStatus'] == 'Failed') {
          continue;
        }

        Timestamp? bookingEnd = data['endDate'] as Timestamp?;
        if (bookingEnd != null) {
          DateTime bookingEndDate = bookingEnd.toDate();
          if (bookingEndDate.isAfter(widget.startDate) ||
              bookingEndDate.isAtSameMomentAs(widget.startDate)) {
            String? vehicleNum = data['VehicleNumber']?.toString() ?? data['vehiclenumber']?.toString();
            if (vehicleNum != null && vehicleNum.isNotEmpty) {
              bookedVehicleNumbers.add(vehicleNum.trim().toLowerCase());
            }
          }
        }
      }

      return bookedVehicleNumbers;
    } catch (e) {
      print("Error checking booked vehicles: $e");
      return [];
    }
  }

  @override
  void initState() {
    super.initState();
    _stream = _buildStream();
  }

  Future<void> _openFilter() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (context) => const CarFilterPage()),
    );
    if (result != null) {
      setState(() {
        _filters = result;
        _stream = _buildStream();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromRGBO(33, 150, 243, 1),
              Color.fromRGBO(13, 71, 161, 1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom AppBar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 22),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const Expanded(
                      child: Text(
                        'Available Cars',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    IconButton(
                      onPressed: _openFilter,
                      icon: const Icon(Icons.filter_list_alt, color: Colors.white, size: 28),
                    ),
                  ],
                ),
              ),

              // Body
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF5F7FA),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: FutureBuilder<List<String>>(
                    future: _getAlreadyBookedVehicleIds(),
                    builder: (context, bookedSnapshot) {
                      if (bookedSnapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Color.fromRGBO(33, 150, 243, 1),
                          ),
                        );
                      }

                      List<String> bookedVehicleNumbers = bookedSnapshot.data ?? [];

                      return StreamBuilder<QuerySnapshot>(
                        stream: _stream,
                        builder: (context, Csnapshot) {
                          if (!Csnapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Color.fromRGBO(33, 150, 243, 1),
                              ),
                            );
                          }

                          var carList = Csnapshot.data!.docs;

                          carList = carList.where((doc) {
                            var data = doc.data() as Map<String, dynamic>;
                            String vNumber = (data['VehicleNumber'] ?? '').toString().trim().toLowerCase();
                            return !bookedVehicleNumbers.contains(vNumber);
                          }).toList();

                          if (_filters.containsKey('passengers')) {
                            int minPassengers = _filters['passengers'] as int;
                            carList = carList.where((doc) {
                              var data = doc.data() as Map<String, dynamic>;
                              int capacity = int.tryParse(data['PassengerCapacity']?.toString() ?? '0') ?? 0;
                              return capacity >= minPassengers;
                            }).toList();
                          }

                          if (carList.isEmpty) {
                            return const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.no_crash, size: 64, color: Colors.grey),
                                  SizedBox(height: 16),
                                  Text(
                                    "No vehicles available",
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.grey),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "Try changing your trip dates or filter options",
                                    style: TextStyle(fontSize: 14, color: Colors.grey),
                                  ),
                                ],
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: carList.length,
                            itemBuilder: (context, index) {
                              var car = carList[index].data() as Map<String, dynamic>;

                              int dailyPrice = int.tryParse(car['Price'].toString()) ?? 0;
                              int totalPrice = dailyPrice * widget.totalDays;
                              String imageUrl = car['ImageURL']?.toString() ?? car['ImageUrl']?.toString() ?? '';

                              return Container(
                                margin: const EdgeInsets.only(bottom: 20),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.06),
                                      blurRadius: 15,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Image
                                    ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(24),
                                        topRight: Radius.circular(24),
                                      ),
                                      child: imageUrl.isNotEmpty
                                          ? Image.network(
                                              imageUrl,
                                              height: 200,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                              loadingBuilder: (context, child, loadingProgress) {
                                                if (loadingProgress == null) return child;
                                                return Container(
                                                  height: 200,
                                                  color: Colors.grey[200],
                                                  child: const Center(
                                                    child: CircularProgressIndicator(
                                                      color: Color.fromRGBO(33, 150, 243, 1),
                                                    ),
                                                  ),
                                                );
                                              },
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  height: 200,
                                                  color: Colors.grey[200],
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Icon(Icons.broken_image, size: 50, color: Colors.grey[400]),
                                                      const SizedBox(height: 8),
                                                      Text('Image not available', style: TextStyle(color: Colors.grey[600])),
                                                    ],
                                                  ),
                                                );
                                              },
                                            )
                                          : Container(
                                              height: 200,
                                              color: Colors.grey[200],
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Icon(Icons.directions_car, size: 50, color: Colors.grey[400]),
                                                  const SizedBox(height: 8),
                                                  Text('No Image', style: TextStyle(color: Colors.grey[600])),
                                                ],
                                              ),
                                            ),
                                    ),

                                    Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Car Name & Brand
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  "${car['Brand'] ?? ''} ${car['CarName'] ?? ''}",
                                                  style: const TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black87,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromRGBO(33, 150, 243, 1).withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(20),
                                                ),
                                                child: Text(
                                                  car['CarType'] ?? 'N/A',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                    color: const Color.fromRGBO(33, 150, 243, 1),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),

                                          // Price
                                          Row(
                                            children: [
                                              Text(
                                                "Rs $totalPrice/=",
                                                style: const TextStyle(
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color.fromRGBO(33, 150, 243, 1),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                "(${widget.totalDays} days)",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.grey[600],
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            "Rs $dailyPrice/= per day",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          const SizedBox(height: 12),

                                          // Features
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: Colors.grey[50],
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    _buildFeatureIcon(Icons.mode_fan_off_sharp, car['ACType'] ?? 'N/A'),
                                                    _buildFeatureIcon(Icons.person, car['PassengerCapacity']?.toString() ?? 'N/A'),
                                                    _buildFeatureIcon(Icons.local_gas_station, car['FuelType'] ?? 'N/A'),
                                                  ],
                                                ),
                                                const SizedBox(height: 8),
                                                Row(
                                                  children: [
                                                    _buildFeatureIcon(Icons.directions_car, car['CarType'] ?? 'N/A'),
                                                    _buildFeatureIcon(Icons.account_tree_outlined, car['GearType'] ?? 'N/A'),
                                                    _buildFeatureIcon(Icons.calendar_today, car['Year']?.toString() ?? 'N/A'),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 12),

                                          // Vehicle Number
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: Colors.amber[50],
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: Colors.amber[200]!),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(Icons.confirmation_number, size: 16, color: Colors.amber[700]),
                                                const SizedBox(width: 8),
                                                Text(
                                                  "Vehicle: ${car['VehicleNumber'] ?? 'N/A'}",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.amber[800],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 16),

                                          // Stream for rates and Book Button
                                          StreamBuilder<DocumentSnapshot>(
                                            stream: FirebaseFirestore.instance
                                                .collection('CarRates')
                                                .doc(car['CarType'])
                                                .snapshots(),
                                            builder: (context, rateSnapshot) {
                                              if (!rateSnapshot.hasData || rateSnapshot.data!.data() == null) {
                                                return const Center(
                                                  child: SizedBox(
                                                    height: 20,
                                                    width: 20,
                                                    child: CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: Color.fromRGBO(33, 150, 243, 1),
                                                    ),
                                                  ),
                                                );
                                              }

                                              var rate = rateSnapshot.data!.data() as Map<String, dynamic>;

                                              return Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: _buildRateCard(
                                                          '1km Price',
                                                          'Rs ${rate['pricePerKm']}/=',
                                                          Icons.speed,
                                                          Colors.green,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Expanded(
                                                        child: _buildRateCard(
                                                          'Down Payment',
                                                          'Rs ${rate['downPayment']}',
                                                          Icons.payments,
                                                          Colors.orange,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 16),

                                                  Builder(
                                                    builder: (context) {
                                                      User? user = FirebaseAuth.instance.currentUser;

                                                      if (user == null) {
                                                        return Container(
                                                          width: double.infinity,
                                                          height: 50,
                                                          decoration: BoxDecoration(
                                                            gradient: const LinearGradient(
                                                              colors: [
                                                                Color.fromRGBO(33, 150, 243, 1),
                                                                Color.fromRGBO(13, 71, 161, 1),
                                                              ],
                                                            ),
                                                            borderRadius: BorderRadius.circular(12),
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: const Color.fromRGBO(33, 150, 243, 1).withOpacity(0.3),
                                                                blurRadius: 10,
                                                                offset: const Offset(0, 4),
                                                              ),
                                                            ],
                                                          ),
                                                          child: ElevatedButton(
                                                            onPressed: () {
                                                              ScaffoldMessenger.of(context).showSnackBar(
                                                                const SnackBar(
                                                                  content: Text('Please Login to Book a Car!'),
                                                                  backgroundColor: Colors.orange,
                                                                ),
                                                              );
                                                            },
                                                            style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.transparent,
                                                              shadowColor: Colors.transparent,
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(12),
                                                              ),
                                                            ),
                                                            child: const Text(
                                                              "LOGIN TO BOOK",
                                                              style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight: FontWeight.bold,
                                                                color: Colors.white,
                                                                letterSpacing: 1.5,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      } else {
                                                        return Container(
                                                          width: double.infinity,
                                                          height: 50,
                                                          decoration: BoxDecoration(
                                                            gradient: const LinearGradient(
                                                              colors: [
                                                                Color.fromRGBO(33, 150, 243, 1),
                                                                Color.fromRGBO(13, 71, 161, 1),
                                                              ],
                                                            ),
                                                            borderRadius: BorderRadius.circular(12),
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: const Color.fromRGBO(33, 150, 243, 1).withOpacity(0.3),
                                                                blurRadius: 10,
                                                                offset: const Offset(0, 4),
                                                              ),
                                                            ],
                                                          ),
                                                          child: ElevatedButton(
                                                            onPressed: () {
                                                              Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                  builder: (context) => PaymentPage(
                                                                    location: widget.location,
                                                                    startDate: widget.startDate,
                                                                    endDate: widget.endDate,
                                                                    carData: car,
                                                                    rateData: rate,
                                                                    totalPrice: totalPrice,
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                            style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.transparent,
                                                              shadowColor: Colors.transparent,
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(12),
                                                              ),
                                                            ),
                                                            child: const Row(
                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                              children: [
                                                                Icon(Icons.book_online, color: Colors.white),
                                                                SizedBox(width: 10),
                                                                Text(
                                                                  "BOOK NOW",
                                                                  style: TextStyle(
                                                                    fontSize: 16,
                                                                    fontWeight: FontWeight.bold,
                                                                    color: Colors.white,
                                                                    letterSpacing: 1.5,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRateCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}