import 'package:flutter/material.dart';
import '../models/bike_model.dart';
import '../theme/app_colors.dart';
import 'package:intl/intl.dart';
import '../services/notification_service.dart';

class BookingScreen extends StatefulWidget {
  final Bike bike;
  const BookingScreen({super.key, required this.bike});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _pickupLocationController = TextEditingController();
  final TextEditingController _dropLocationController = TextEditingController();
  late TextEditingController _fareController;

  @override
  void initState() {
    super.initState();
    _fareController = TextEditingController(text: widget.bike.pricePerDay);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.cyan,
              onPrimary: AppColors.darkBlue,
              surface: AppColors.darkBlueSecondary,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Your Ride'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Selected Bike Summary
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.darkBlueSecondary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        widget.bike.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.bike.name,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          widget.bike.model,
                          style: const TextStyle(color: AppColors.textGrey),
                        ),
                        Text(
                          '₹${widget.bike.pricePerDay}/day',
                          style: const TextStyle(color: AppColors.cyan, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              const Text('Personal Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person, color: AppColors.cyan),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone, color: AppColors.cyan),
                ),
              ),
              const SizedBox(height: 32),
              
              const Text('Booking Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              // Date Selection
              GestureDetector(
                onTap: () => _selectDate(context),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.darkBlueSecondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, color: AppColors.cyan),
                      const SizedBox(width: 16),
                      Text(
                        DateFormat('EEE, MMM d, yyyy').format(selectedDate),
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      const Spacer(),
                      const Icon(Icons.edit, size: 18, color: AppColors.textGrey),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              TextField(
                controller: _pickupLocationController,
                decoration: const InputDecoration(
                  labelText: 'Pickup Location',
                  hintText: 'Where should the driver come?',
                  prefixIcon: Icon(Icons.my_location, color: AppColors.cyan),
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _dropLocationController,
                decoration: const InputDecoration(
                  labelText: 'Drop Location',
                  hintText: 'Where do you want to go?',
                  prefixIcon: Icon(Icons.location_on, color: AppColors.cyan),
                ),
              ),
              const SizedBox(height: 16),
              
              TextField(
                controller: _fareController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Your Offer (₹)',
                  hintText: 'How much are you offering for this ride?',
                  prefixIcon: Icon(Icons.currency_rupee, color: AppColors.cyan),
                ),
              ),
              
              const SizedBox(height: 40),
              
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Send Local Notification for Taxi Request
                    NotificationService.showInstantNotification(
                      '🚖 Ride Requested!',
                      'Request sent for ${widget.bike.name}. Pickup: ${_pickupLocationController.text} to ${_dropLocationController.text} for ₹${_fareController.text}.',
                    );
                    
                    // Go back to Home
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ride Request Sent Successfully!'),
                        backgroundColor: AppColors.cyan,
                      ),
                    );
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text('REQUEST RIDE', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkBlueSecondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: AppColors.cyan, size: 80),
            const SizedBox(height: 24),
            const Text(
              'Booking Confirmed!',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Your ride for ${widget.bike.name} is ready.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textGrey),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text('BACK TO HOME'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
