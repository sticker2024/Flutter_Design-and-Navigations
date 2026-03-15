import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../theme/app_theme.dart';

class BookingScreen extends StatefulWidget {
  final Map<String, dynamic> destination;

  const BookingScreen({super.key, required this.destination});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? selectedDate;
  int travelers = 2;
  String selectedPackage = 'Standard';
  String selectedMeal = 'Breakfast Included';
  bool insuranceIncluded = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _specialRequestsController = TextEditingController();

  final List<String> packages = ['Standard', 'Premium', 'Luxury'];
  final List<String> mealOptions = ['Room Only', 'Breakfast Included', 'Half Board', 'Full Board', 'All Inclusive'];

  int get totalPrice {
    int basePrice = widget.destination['price'] * travelers;
    if (selectedPackage == 'Premium') basePrice += 300 * travelers;
    if (selectedPackage == 'Luxury') basePrice += 800 * travelers;
    if (insuranceIncluded) basePrice += 50 * travelers;
    return basePrice;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Complete Your Booking',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Indicator
            Row(
              children: [
                _buildProgressStep(1, 'Details', true),
                Expanded(child: Divider(color: Colors.grey.shade300, thickness: 2)),
                _buildProgressStep(2, 'Payment', false),
                Expanded(child: Divider(color: Colors.grey.shade300, thickness: 2)),
                _buildProgressStep(3, 'Confirm', false),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Booking Summary Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            widget.destination['imageUrl'],
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 80,
                                height: 80,
                                color: Colors.grey.shade300,
                                child: const Icon(Icons.broken_image),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.destination['name'],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      size: 14, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      widget.destination['location'],
                                      style: const TextStyle(color: Colors.grey),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      size: 14, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${widget.destination['rating']} (${widget.destination['reviews']} reviews)',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Personal Information
            const Text(
              'Personal Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildTextField(
              controller: _nameController,
              label: 'Full Name',
              icon: Icons.person_outline,
              hint: 'Enter your full name',
            ),
            
            const SizedBox(height: 12),
            
            _buildTextField(
              controller: _emailController,
              label: 'Email Address',
              icon: Icons.email_outlined,
              hint: 'Enter your email',
              keyboardType: TextInputType.emailAddress,
            ),
            
            const SizedBox(height: 12),
            
            _buildTextField(
              controller: _phoneController,
              label: 'Phone Number',
              icon: Icons.phone_outlined,
              hint: 'Enter your phone number',
              keyboardType: TextInputType.phone,
            ),
            
            const SizedBox(height: 24),
            
            // Booking Details
            const Text(
              'Booking Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Date Selection
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.calendar_today, color: AppTheme.primaryColor, size: 20),
                ),
                title: Text(
                  selectedDate == null
                      ? 'Select Date'
                      : '${selectedDate!.day} ${_getMonth(selectedDate!.month)} ${selectedDate!.year}',
                  style: TextStyle(
                    fontWeight: selectedDate == null ? FontWeight.normal : FontWeight.bold,
                  ),
                ),
                subtitle: const Text('Choose your travel date'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                    builder: (context, child) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          colorScheme: const ColorScheme.light(
                            primary: AppTheme.primaryColor,
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                  if (date != null) {
                    setState(() {
                      selectedDate = date;
                    });
                  }
                },
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Travelers Selection
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.people, color: AppTheme.primaryColor, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Number of Travelers',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Adults (18+)'),
                      Row(
                        children: [
                          _buildCircularButton(
                            icon: Icons.remove,
                            onPressed: travelers > 1
                                ? () => setState(() => travelers--)
                                : null,
                          ),
                          Container(
                            width: 40,
                            alignment: Alignment.center,
                            child: Text(
                              '$travelers',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          _buildCircularButton(
                            icon: Icons.add,
                            onPressed: travelers < 10
                                ? () => setState(() => travelers++)
                                : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Children (0-17)'),
                      Row(
                        children: [
                          _buildCircularButton(
                            icon: Icons.remove,
                            onPressed: null,
                          ),
                          Container(
                            width: 40,
                            alignment: Alignment.center,
                            child: const Text('0'),
                          ),
                          _buildCircularButton(
                            icon: Icons.add,
                            onPressed: null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Package Selection
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: packages.map((package) {
                  return Column(
                    children: [
                      RadioListTile<String>(
                        title: Text(
                          package,
                          style: TextStyle(
                            fontWeight: selectedPackage == package ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        subtitle: Text(_getPackageSubtitle(package)),
                        value: package,
                        groupValue: selectedPackage,
                        activeColor: AppTheme.primaryColor,
                        onChanged: (value) {
                          setState(() {
                            selectedPackage = value!;
                          });
                        },
                      ),
                      if (package != packages.last) Divider(height: 1, color: Colors.grey.shade200),
                    ],
                  );
                }).toList(),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Meal Plan
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Meal Plan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  ...mealOptions.take(3).map((meal) {
                    return RadioListTile<String>(
                      title: Text(meal),
                      value: meal,
                      groupValue: selectedMeal,
                      activeColor: AppTheme.primaryColor,
                      onChanged: (value) {
                        setState(() {
                          selectedMeal = value!;
                        });
                      },
                    );
                  }).toList(),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Travel Insurance
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: CheckboxListTile(
                title: const Text('Travel Insurance'),
                subtitle: const Text('+ \$50 per person (Cancellation protection)'),
                value: insuranceIncluded,
                activeColor: AppTheme.primaryColor,
                onChanged: (value) {
                  setState(() {
                    insuranceIncluded = value!;
                  });
                },
                secondary: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.health_and_safety, color: Colors.green),
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Special Requests
            _buildTextField(
              controller: _specialRequestsController,
              label: 'Special Requests',
              icon: Icons.message_outlined,
              hint: 'Any special requirements?',
              maxLines: 3,
            ),
            
            const SizedBox(height: 24),
            
            // Price Breakdown
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  _buildPriceRow(
                    'Base Price (${widget.destination['price']} x $travelers)',
                    '\$${widget.destination['price'] * travelers}',
                  ),
                  if (selectedPackage != 'Standard')
                    _buildPriceRow(
                      'Package Upgrade (${selectedPackage == 'Premium' ? '+300' : '+800'} x $travelers)',
                      '\$${(selectedPackage == 'Premium' ? 300 : 800) * travelers}',
                    ),
                  if (insuranceIncluded)
                    _buildPriceRow(
                      'Travel Insurance (\$50 x $travelers)',
                      '\$${50 * travelers}',
                    ),
                  const Divider(height: 24),
                  _buildPriceRow(
                    'Total',
                    '\$$totalPrice',
                    isTotal: true,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Terms and Conditions
            Row(
              children: [
                Checkbox(
                  value: true,
                  onChanged: (value) {},
                  activeColor: AppTheme.primaryColor,
                ),
                Expanded(
                  child: Text(
                    'I agree to the Terms and Conditions and Cancellation Policy',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Confirm Button
            CustomButton(
              text: 'Proceed to Payment',
              onPressed: () {
                _showConfirmationDialog(context);
              },
            ),
            
            const SizedBox(height: 20),
            
            // Secure Payment Note
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline, size: 16, color: Colors.grey.shade500),
                const SizedBox(width: 8),
                Text(
                  'Secure payment - Your data is protected',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressStep(int step, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppTheme.primaryColor : Colors.grey.shade300,
          ),
          child: Center(
            child: Text(
              step.toString(),
              style: TextStyle(
                color: isActive ? Colors.white : Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? AppTheme.primaryColor : Colors.grey.shade500,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: AppTheme.primaryColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildCircularButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: onPressed != null ? AppTheme.primaryColor : Colors.grey.shade300,
        ),
      ),
      child: IconButton(
        icon: Icon(icon, size: 16),
        onPressed: onPressed,
        color: onPressed != null ? AppTheme.primaryColor : Colors.grey.shade400,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(maxWidth: 30, maxHeight: 30),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 20 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? AppTheme.primaryColor : null,
            ),
          ),
        ],
      ),
    );
  }

  String _getPackageSubtitle(String package) {
    switch (package) {
      case 'Standard':
        return 'Basic amenities, standard room';
      case 'Premium':
        return 'Better view, premium amenities + \$300';
      case 'Luxury':
        return 'VIP treatment, luxury suite + \$800';
      default:
        return '';
    }
  }

  String _getMonth(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  void _showConfirmationDialog(BuildContext context) {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in your name'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_emailController.text.isEmpty || !_emailController.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a date'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Booking Confirmed!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Your trip to ${widget.destination['name']} has been successfully booked.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                'Booking reference: TRAV${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Back to detail
                Navigator.pop(context); // Back to home
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Booking confirmed! Check your email at ${_emailController.text}'),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 3),
                  ),
                );
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}