import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; 
import 'package:intl/intl.dart'; 
import 'bottuomnavigation.dart';

class Confrom extends StatefulWidget {
  final String bookingId;

  const Confrom({super.key, required this.bookingId});
  
  @override
  State<Confrom> createState() => _ConfromState();
}

class _ConfromState extends State<Confrom> {
  String _getCarImageUrl(Map<String, dynamic> bookingData) {
    if (bookingData.containsKey('carImageURL') && bookingData['carImageURL'] != null) {
      String url = bookingData['carImageURL'].toString();
      if (url.isNotEmpty) return url;
    }
    
    if (bookingData.containsKey('carData') && bookingData['carData'] is Map) {
      var carData = bookingData['carData'] as Map<String, dynamic>;
      if (carData.containsKey('ImageURL') && carData['ImageURL'] != null) {
        String url = carData['ImageURL'].toString();
        if (url.isNotEmpty) return url;
      }
      if (carData.containsKey('ImageUrl') && carData['ImageUrl'] != null) {
        String url = carData['ImageUrl'].toString();
        if (url.isNotEmpty) return url;
      }
    }
    return '';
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
                        'Booking Confirmation',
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
                  child: FutureBuilder<DocumentSnapshot>(
                    future: FirebaseFirestore.instance.collection('Bookings').doc(widget.bookingId).get(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Color.fromRGBO(33, 150, 243, 1),
                          ),
                        );
                      }

                      if (snapshot.hasError || !snapshot.hasData || !snapshot.data!.exists) {
                        return const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.error_outline, size: 64, color: Colors.red),
                              SizedBox(height: 16),
                              Text(
                                "Error loading booking details.",
                                style: TextStyle(fontSize: 18, color: Colors.grey),
                              ),
                            ],
                          ),
                        );
                      }

                      var bookingData = snapshot.data!.data() as Map<String, dynamic>;

                      DateTime start = (bookingData['startDate'] as Timestamp).toDate();
                      DateTime end = (bookingData['endDate'] as Timestamp).toDate();
                      
                      String pickUpDate = DateFormat('yyyy-MM-dd').format(start);
                      String returnDate = DateFormat('yyyy-MM-dd').format(end);

                      int totalDays = end.difference(start).inDays;
                      if (totalDays == 0) totalDays = 1;

                      int pricePerDay = int.tryParse(bookingData['pricePerDay'].toString()) ?? 0;
                      int totalPrice = pricePerDay * totalDays;
                      String carImageUrl = _getCarImageUrl(bookingData);

                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const SizedBox(height: 10),

                            // Success Icon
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
                                    color: Colors.green.withOpacity(0.3),
                                    blurRadius: 30,
                                    spreadRadius: 5,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.check_circle_outline,
                                size: 70,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 16),
                            
                            const Text(
                              'Booking Confirmed!',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Your booking has been successfully confirmed',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Booking ID Card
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
                                    'BOOKING ID',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.7),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '#${widget.bookingId}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Booking Details Card
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.06),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.grey.shade100,
                                  width: 1.5,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Car Image and Details
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 120,
                                        height: 100,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: Colors.grey[200],
                                        ),
                                        child: carImageUrl.isNotEmpty
                                            ? ClipRRect(
                                                borderRadius: BorderRadius.circular(12),
                                                child: Image.network(
                                                  carImageUrl,
                                                  fit: BoxFit.cover,
                                                  width: 120,
                                                  height: 100,
                                                  loadingBuilder: (context, child, loadingProgress) {
                                                    if (loadingProgress == null) return child;
                                                    return const Center(
                                                      child: CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                        color: Color.fromRGBO(33, 150, 243, 1),
                                                      ),
                                                    );
                                                  },
                                                  errorBuilder: (context, error, stackTrace) {
                                                    return Container(
                                                      color: Colors.grey[200],
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Icon(Icons.broken_image, size: 30, color: Colors.grey[400]),
                                                          const SizedBox(height: 4),
                                                          Text('No Image', style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ),
                                              )
                                            : Container(
                                                color: Colors.grey[200],
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.directions_car, size: 40, color: Colors.grey[400]),
                                                    const SizedBox(height: 4),
                                                    Text('No Image', style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                                                  ],
                                                ),
                                              ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "${bookingData['carBrand']} ${bookingData['carName']}".toUpperCase(),
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: Color.fromRGBO(33, 150, 243, 1),
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            _buildDetailRow('Type', bookingData['carType'] ?? 'N/A'),
                                            _buildDetailRow('Vehicle No', bookingData['vehiclenumber'] ?? 'N/A'),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 20),
                                  const Divider(color: Colors.grey, thickness: 1),

                                  // Date and Price Details
                                  const SizedBox(height: 12),
                                  _buildDetailRow(
                                    'Pick Up Date',
                                    pickUpDate,
                                    icon: Icons.calendar_today,
                                    iconColor: Colors.green,
                                  ),
                                  const SizedBox(height: 8),
                                  _buildDetailRow(
                                    'Return Date',
                                    returnDate,
                                    icon: Icons.calendar_today,
                                    iconColor: Colors.orange,
                                  ),
                                  const SizedBox(height: 8),
                                  _buildDetailRow(
                                    'Total Days',
                                    '$totalDays Days',
                                    icon: Icons.timer,
                                    iconColor: Colors.blue,
                                  ),
                                  
                                  const SizedBox(height: 12),
                                  const Divider(color: Colors.grey, thickness: 1),
                                  const SizedBox(height: 12),
                                  
                                  // Total Price
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color.fromRGBO(33, 150, 243, 1),
                                          Color.fromRGBO(13, 71, 161, 1),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Total Amount',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          'Rs $totalPrice/=',
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),

                            // DONE Button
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
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(builder: (context) => BottuomNavigation()),
                                    (route) => false,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.home, color: Colors.white),
                                    SizedBox(width: 12),
                                    Text(
                                      "GO TO HOME",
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

  Widget _buildDetailRow(String label, String value, {IconData? icon, Color? iconColor}) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16, color: iconColor ?? Colors.grey[600]),
          const SizedBox(width: 8),
        ],
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}