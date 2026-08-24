import 'package:flutter/material.dart';
import 'confrom.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PaymentPage extends StatefulWidget {
  final String location;
  final DateTime startDate;
  final DateTime endDate;
  final Map<String, dynamic> carData;
  final Map<String, dynamic> rateData;
  final int totalPrice;

  const PaymentPage({
    super.key,
    required this.location,
    required this.startDate,
    required this.endDate,
    required this.carData,
    required this.rateData,
    required this.totalPrice,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final cardNumberController = TextEditingController();
  final cvcController = TextEditingController();
  String? selectedMonth = "01";
  String? selectedYear = "2026";

  final List<String> months = [
    "01","02","03","04","05","06",
    "07","08","09","10","11","12"
  ];

  final List<String> years = [
    "2026","2027","2028","2029","2030",
    "2031","2032","2033","2034","2035"
  ];

  Future<void> _saveBookingToFirebase() async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(
            color: Color.fromRGBO(33, 150, 243, 1),
          ),
        ),
      );

      User? currentUser = FirebaseAuth.instance.currentUser;
      String userName = currentUser?.displayName ?? "Customer";
      String userEmail = currentUser?.email ?? "No Email";
      String userId = currentUser?.uid ?? "No ID";

      int totalDays = widget.endDate.difference(widget.startDate).inDays;
      if (totalDays == 0) totalDays = 1;

      String carImageURL = widget.carData['ImageURL']?.toString() ?? 
                           widget.carData['ImageUrl']?.toString() ?? 
                           '';

      DocumentReference docRef = await FirebaseFirestore.instance.collection('Bookings').add({
        'userId': userId,
        'userName': userName,
        'userEmail': userEmail,
        'location': widget.location,
        'startDate': widget.startDate,
        'endDate': widget.endDate,
        'totalPrice': widget.totalPrice,
        'totalDays': totalDays,
        'carbrand': widget.carData['Brand'], 
        'carName': widget.carData['CarName'],
        'carType': widget.carData['CarType'],
        'vehiclenumber': widget.carData['VehicleNumber'], 
        'gearType': widget.carData['GearType'],
        'fuelType': widget.carData['FuelType'],
        'pricePerDay': widget.carData['Price'],
        'acType': widget.carData['ACType'],
        'passengerCapacity': widget.carData['PassengerCapacity'],
        'year': widget.carData['Year'],
        'carImageURL': carImageURL,
        'carData': widget.carData,
        'downPayment': widget.rateData['downPayment'],
        'pricePerKm': widget.rateData['pricePerKm'],
        'bookedAt': FieldValue.serverTimestamp(),
        'paymentStatus': 'Success',
        'status': 'confirmed',
      });

      String newBookingId = docRef.id;

      if (mounted) {
        Navigator.pop(context);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Confrom(bookingId: newBookingId),
          ),
        );
      }
    } catch (e) {
      if (mounted) Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Firebase Error: $e")),
      );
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
                        'Payment',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // Body
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),

                        // Card Icon and Title
                        Center(
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color.fromRGBO(33, 150, 243, 1),
                                      Color.fromRGBO(13, 71, 161, 1),
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color.fromRGBO(33, 150, 243, 1).withOpacity(0.3),
                                      blurRadius: 20,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.credit_card,
                                  size: 60,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Card Payment',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Enter your card details',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Amount Display
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color.fromRGBO(33, 150, 243, 1),
                                Color.fromRGBO(13, 71, 161, 1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color.fromRGBO(33, 150, 243, 1).withOpacity(0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Total Amount',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Rs ${widget.totalPrice}/=',
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                '(${widget.endDate.difference(widget.startDate).inDays + 1} days)',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Card Number
                        const Text(
                          'Card Number',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200, width: 1.5),
                          ),
                          child: TextField(
                            controller: cardNumberController,
                            keyboardType: TextInputType.number,
                            maxLength: 16,
                            style: const TextStyle(fontSize: 16),
                            decoration: InputDecoration(
                              hintText: 'Enter 16-digit card number',
                              prefixIcon: const Icon(
                                Icons.credit_card,
                                color: Color.fromRGBO(33, 150, 243, 1),
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                              counterText: '',
                              suffixIcon: cardNumberController.text.length == 16
                                  ? const Icon(Icons.check_circle, color: Colors.green)
                                  : null,
                            ),
                            onChanged: (value) {
                              setState(() {});
                            },
                          ),
                        ),
                        if (cardNumberController.text.isNotEmpty && cardNumberController.text.length != 16)
                          Padding(
                            padding: const EdgeInsets.only(top: 4, left: 12),
                            child: Row(
                              children: [
                                const Icon(Icons.error_outline, size: 14, color: Colors.red),
                                const SizedBox(width: 4),
                                Text(
                                  'Card number must be 16 digits',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.red[700],
                                  ),
                                ),
                              ],
                            ),
                          ),

                        const SizedBox(height: 20),

                        // Month & Year Row
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Month',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: Colors.grey.shade200, width: 1.5),
                                    ),
                                    child: DropdownButtonFormField<String>(
                                      initialValue: selectedMonth,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      ),
                                      dropdownColor: Colors.white,
                                      icon: const Icon(Icons.arrow_drop_down, color: Color.fromRGBO(33, 150, 243, 1)),
                                      style: const TextStyle(fontSize: 16, color: Colors.black),
                                      items: months.map((month) {
                                        return DropdownMenuItem(
                                          value: month,
                                          child: Text(month),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        setState(() {
                                          selectedMonth = value;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Year',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: Colors.grey.shade200, width: 1.5),
                                    ),
                                    child: DropdownButtonFormField<String>(
                                      initialValue: selectedYear,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      ),
                                      dropdownColor: Colors.white,
                                      icon: const Icon(Icons.arrow_drop_down, color: Color.fromRGBO(33, 150, 243, 1)),
                                      style: const TextStyle(fontSize: 16, color: Colors.black),
                                      items: years.map((year) {
                                        return DropdownMenuItem(
                                          value: year,
                                          child: Text(year),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        setState(() {
                                          selectedYear = value;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // CVC
                        const Text(
                          'CVC',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200, width: 1.5),
                          ),
                          child: TextField(
                            controller: cvcController,
                            keyboardType: TextInputType.number,
                            maxLength: 3,
                            obscureText: true,
                            style: const TextStyle(fontSize: 16),
                            decoration: const InputDecoration(
                              hintText: 'Enter 3-digit CVC',
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                color: Color.fromRGBO(33, 150, 243, 1),
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                              counterText: '',
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Payment Button
                        Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color.fromRGBO(33, 150, 243, 1),
                                Color.fromRGBO(13, 71, 161, 1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color.fromRGBO(33, 150, 243, 1).withOpacity(0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: () {
                              if (cardNumberController.text.isEmpty || cvcController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Please fill all fields"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              if (cardNumberController.text.length != 16) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Card number must be 16 digits"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              if (cvcController.text.length != 3) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("CVC must be 3 digits"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              _saveBookingToFirebase();
                            },
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.payment, color: Colors.white),
                                SizedBox(width: 12),
                                Text(
                                  "PAY NOW",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Footer
                        Center(
                          child: Text(
                            '© 2026 Speed Rentals',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade400,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    cardNumberController.dispose();
    cvcController.dispose();
    super.dispose();
  }
}