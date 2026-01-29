import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class BookingScreen extends StatefulWidget {
  final String title;
  final int price;
  final String month;

  const BookingScreen({
    super.key,
    required this.title,
    required this.price,
    required this.month,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String? selectedSlot;
  int persons = 1;
  String name = '';
  String email = '';
  String phone = '';

  List<String> get slots => [
    'Slot 1: 1–5 ${widget.month}',
    'Slot 2: 6–10 ${widget.month}',
    'Slot 3: 11–15 ${widget.month}',
    'Slot 4: 16–20 ${widget.month}',
  ];


  int get totalPrice => persons * widget.price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Booking Details',
        style: TextStyle(color: Colors.black),),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Trip title
              Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // SLOT SELECTION
              DropdownButtonFormField<String>(
                dropdownColor: AppColors.background,
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Select Slot',
                  labelStyle: const TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),

                ),
                items: slots
                    .map(
                      (slot) => DropdownMenuItem(
                    value: slot,
                    child: Text(slot,
                    style: const TextStyle(color: Colors.black),),
                  ),
                )
                    .toList(),
                value: selectedSlot,
                onChanged: (value) {
                  setState(() => selectedSlot = value);
                },
                validator: (value) =>
                value == null ? 'Please select a slot' : null,
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
              ),

              const SizedBox(height: 20),

              // PERSON COUNT
              Text(
                'Number of Persons',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  IconButton(
                    onPressed: persons > 1
                        ? () => setState(() => persons--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline, color: Colors.black,),
                  ),
                  Text(
                    persons.toString(),
                    style: const TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  IconButton(
                    onPressed: () => setState(() => persons++),
                    icon: const Icon(Icons.add_circle_outline, color: Colors.black,),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // NAME
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter your name' : null,
                onSaved: (value) => name = value!,
              ),

              const SizedBox(height: 16),

              // EMAIL
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
                validator: (value) =>
                value == null || !value.contains('@')
                    ? 'Enter a valid email'
                    : null,
                onSaved: (value) => email = value!,
              ),

              const SizedBox(height: 16),

              // PHONE
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black)
                  ),
                ),
                keyboardType: TextInputType.phone,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
                validator: (value) =>
                value == null || value.length < 10
                    ? 'Enter valid phone number'
                    : null,
                onSaved: (value) => phone = value!,
              ),

              const SizedBox(height: 30),

              // TOTAL PRICE
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Text(
                      'Total Price',
                      style: TextStyle(fontSize: 18),
                    ),
                    const Spacer(),
                    Text(
                      '₹$totalPrice',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // CONFIRM BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      // Future: send this data to DB
                      //Future: trigger notification

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Booking Confirmed!'),
                        ),
                      );

                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    'Confirm Booking',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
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
}
