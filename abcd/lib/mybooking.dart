import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:flutter/services.dart';
import 'bottuomnavigation.dart';

class Mybooking extends StatefulWidget {
  const Mybooking({super.key});

  @override
  State<Mybooking> createState() => _MybookingState();
}

class _MybookingState extends State<Mybooking> {
  final User? currentUser = FirebaseAuth.instance.currentUser;

  Future<void> _cancelBooking(String docId) async {
    try {
      await FirebaseFirestore.instance.collection('Bookings').doc(docId).delete();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Booking cancelled successfully!'), backgroundColor: Colors.green),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  String _getCarImageUrl(Map<String, dynamic> booking) {
    if (booking.containsKey('carImageURL') && booking['carImageURL'] != null) {
      String url = booking['carImageURL'].toString();
      if (url.isNotEmpty) return url;
    }
    if (booking.containsKey('carData') && booking['carData'] is Map) {
      var carData = booking['carData'] as Map<String, dynamic>;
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

  Future<void> _generatePdf(Map<String, dynamic> booking, String bookingId, String pickUp, String returnD) async {
    final pdf = pw.Document();

    final ByteData imageData = await rootBundle.load('assets/logoo.png');
    final Uint8List imageBytes = imageData.buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(24),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Image(pw.MemoryImage(imageBytes), width: 150, height: 120),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          "SPEED CAR RENTALS",
                          style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: PdfColors.blue),
                        ),
                        pw.Text("Booking Receipt", style: pw.TextStyle(fontSize: 14, color: PdfColors.grey)),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 10),
                pw.Divider(thickness: 2),
                pw.SizedBox(height: 15),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text("Booking ID: #$bookingId", style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
                    pw.Text("Location: ${booking['location'] ?? 'N/A'}", style: pw.TextStyle(fontSize: 12)),
                  ],
                ),
                pw.SizedBox(height: 20),
                pw.Container(
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey300),
                    borderRadius: pw.BorderRadius.circular(5),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text("🚗 Vehicle Details", style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 8),
                      _buildPdfRow("Brand & Name", "${booking['carbrand'] ?? ''} ${booking['carName'] ?? ''}"),
                      _buildPdfRow("Type", booking['carType'] ?? 'N/A'),
                      _buildPdfRow("Gear", booking['gearType'] ?? 'N/A'),
                      _buildPdfRow("Fuel", booking['fuelType'] ?? 'N/A'),
                      _buildPdfRow("Vehicle No.", booking['vehiclenumber'] ?? 'N/A'),
                    ],
                  ),
                ),
                pw.SizedBox(height: 20),
                pw.Container(
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey300),
                    borderRadius: pw.BorderRadius.circular(5),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text("📅 Rental Duration & Price", style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 8),
                      _buildPdfRow("Pick‑Up", pickUp),
                      _buildPdfRow("Return", returnD),
                      _buildPdfRow("Price / Day", "RS ${booking['pricePerDay'] ?? '0'}/="),
                      _buildPdfRow("Down Payment", "RS ${booking['downPayment'] ?? '0'}/="),
                    ],
                  ),
                ),
                pw.SizedBox(height: 20),
                pw.Container(
                  padding: const pw.EdgeInsets.all(12),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.green, width: 2),
                    borderRadius: pw.BorderRadius.circular(8),
                    color: PdfColors.green50,
                  ),
                  child: pw.Center(
                    child: pw.Column(
                      children: [
                        pw.Text(
                          "TOTAL PRICE",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 16, color: PdfColors.green700),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          "RS ${booking['totalPrice'] ?? '0'}/=",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 24, color: PdfColors.green),
                        ),
                      ],
                    ),
                  ),
                ),
                pw.SizedBox(height: 30),
                pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text("Thank you for choosing Speed Car Rentals!",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12)),
                      pw.SizedBox(height: 4),
                      pw.Text(" 0761669517  |   Speedretal@gmail.com",
                          style: pw.TextStyle(fontSize: 10, color: PdfColors.grey)),
                      pw.Text("© ${DateTime.now().year} Speed Car Rentals",
                          style: pw.TextStyle(fontSize: 8, color: PdfColors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
  }

  pw.Widget _buildPdfRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: pw.TextStyle(fontSize: 11, color: PdfColors.grey700)),
          pw.Text(value, style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        ],
      ),
    );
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
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const BottuomNavigation()));
                      },
                    ),
                    const Expanded(
                      child: Text(
                        'My Bookings',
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
                    color: Color(0xFFF5F7FA),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: currentUser == null
                      ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.login, size: 64, color: Colors.grey),
                              SizedBox(height: 16),
                              Text("Please login to view bookings."),
                            ],
                          ),
                        )
                      : StreamBuilder<QuerySnapshot>(
                          stream: FirebaseFirestore.instance
                              .collection('Bookings')
                              .where('userId', isEqualTo: currentUser!.uid)
                              .snapshots(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Center(
                                child: CircularProgressIndicator(
                                  color: Color.fromRGBO(33, 150, 243, 1),
                                ),
                              );
                            }
                            if (snapshot.hasError) {
                              return const Center(child: Text("Something went wrong."));
                            }
                            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                              return const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.no_meals, size: 64, color: Colors.grey),
                                    SizedBox(height: 16),
                                    Text(
                                      "No Bookings",
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      "You haven't made any bookings yet",
                                      style: TextStyle(fontSize: 14, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              );
                            }

                            var bookingList = snapshot.data!.docs;

                            return ListView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: bookingList.length,
                              itemBuilder: (context, index) {
                                var booking = bookingList[index].data() as Map<String, dynamic>;
                                String docId = bookingList[index].id;

                                DateTime startDateTime = (booking['startDate'] as Timestamp).toDate();
                                DateTime endDateTime = (booking['endDate'] as Timestamp).toDate();
                                DateTime bookedAtTime = (booking['bookedAt'] as Timestamp).toDate();

                                String pickUpDate = DateFormat('yyyy/MM/dd').format(startDateTime);
                                String returnDate = DateFormat('yyyy/MM/dd').format(endDateTime);

                                int hoursPassedSinceBooking = DateTime.now().difference(bookedAtTime).inHours;
                                bool showCancelButton = hoursPassedSinceBooking < 24;

                                String carImageUrl = _getCarImageUrl(booking);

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
                                        child: carImageUrl.isNotEmpty
                                            ? Image.network(
                                                carImageUrl,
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
                                            // Car Name & Status
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    "${booking['carbrand'] ?? ''} ${booking['carName'] ?? ''}".toUpperCase(),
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
                                                    color: Colors.green.withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(20),
                                                    border: Border.all(color: Colors.green),
                                                  ),
                                                  child: const Text(
                                                    'CONFIRMED',
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.green,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 12),

                                            // Features
                                            Container(
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                color: Colors.grey[50],
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                children: [
                                                  _buildFeatureItem(Icons.ac_unit, booking['acType'] ?? 'AC'),
                                                  _buildFeatureItem(Icons.local_gas_station, booking['fuelType'] ?? 'Petrol'),
                                                  _buildFeatureItem(Icons.settings, booking['gearType'] ?? 'Auto'),
                                                  _buildFeatureItem(Icons.directions_car, booking['carType'] ?? 'SUV'),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(height: 16),

                                            // Details
                                            _buildDetailItem(Icons.calendar_today, 'PickUp Date', pickUpDate, Colors.blue),
                                            _buildDetailItem(Icons.calendar_today, 'Return Date', returnDate, Colors.orange),
                                            _buildDetailItem(Icons.price_change, 'Total Price', 'RS ${booking['totalPrice'] ?? '0'}/=', Colors.green),
                                            _buildDetailItem(Icons.confirmation_number, 'Booking ID', docId, Colors.purple),
                                            const SizedBox(height: 16),

                                            // Action Buttons
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    height: 45,
                                                    decoration: BoxDecoration(
                                                      gradient: const LinearGradient(
                                                        colors: [
                                                          Color.fromRGBO(33, 150, 243, 1),
                                                          Color.fromRGBO(13, 71, 161, 1),
                                                        ],
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: ElevatedButton.icon(
                                                      onPressed: () => _generatePdf(booking, docId, pickUpDate, returnDate),
                                                      icon: const Icon(Icons.download, color: Colors.white, size: 18),
                                                      label: const Text(
                                                        "PDF",
                                                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                                                      ),
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: Colors.transparent,
                                                        shadowColor: Colors.transparent,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(12),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                if (showCancelButton)
                                                  Expanded(
                                                    child: Container(
                                                      height: 45,
                                                      decoration: BoxDecoration(
                                                        color: Colors.red.shade700,
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: ElevatedButton(
                                                        onPressed: () {
                                                          showDialog(
                                                            context: context,
                                                            builder: (context) => AlertDialog(
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(20),
                                                              ),
                                                              title: const Text("Cancel Booking"),
                                                              content: const Text("Are you sure you want to cancel this booking?"),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () => Navigator.pop(context),
                                                                  child: const Text("No"),
                                                                ),
                                                                ElevatedButton(
                                                                  onPressed: () {
                                                                    Navigator.pop(context);
                                                                    _cancelBooking(docId);
                                                                  },
                                                                  style: ElevatedButton.styleFrom(
                                                                    backgroundColor: Colors.red,
                                                                    shape: RoundedRectangleBorder(
                                                                      borderRadius: BorderRadius.circular(10),
                                                                    ),
                                                                  ),
                                                                  child: const Text("Yes, Cancel"),
                                                                ),
                                                              ],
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
                                                          "CANCEL",
                                                          style: TextStyle(
                                                            fontWeight: FontWeight.bold,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                else
                                                  Expanded(
                                                    child: Container(
                                                      height: 45,
                                                      decoration: BoxDecoration(
                                                        color: Colors.grey.shade300,
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: const Center(
                                                        child: Text(
                                                          "CANCELLATION\nCLOSED",
                                                          textAlign: TextAlign.center,
                                                          style: TextStyle(
                                                            fontWeight: FontWeight.bold,
                                                            color: Colors.red,
                                                            fontSize: 10,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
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
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}