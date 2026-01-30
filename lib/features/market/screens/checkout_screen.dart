import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import '../../../services/cart_service.dart';

class CheckoutScreen extends StatefulWidget {
  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _notesController = TextEditingController();
  
  String _paymentMethod = 'cash_on_delivery';
  bool _isLoading = false;
  bool _saveAddress = true;
  
  // Focus nodes for better navigation
  final _nameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _addressFocus = FocusNode();
  final _cityFocus = FocusNode();
  final _pincodeFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadSavedAddress();
  }

  Future<void> _loadSavedAddress() async {
    // In a real app, you would load saved address from shared preferences or API
    await Future.delayed(Duration(milliseconds: 100));
    
    // Example of loading saved data (you can replace with actual data loading)
    if (mounted) {
      setState(() {
        _nameController.text = '';
        _phoneController.text = '';
        _addressController.text = '';
        _cityController.text = '';
        _pincodeController.text = '';
        _notesController.text = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);
    final cartTotal = cartService.cartTotal;
    final deliveryCharge = _calculateDeliveryCharge(cartTotal);
    final grandTotal = cartTotal + deliveryCharge;

    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout'),
        backgroundColor: Colors.green,
        elevation: 0,
        centerTitle: true,
      ),
      body: _isLoading
          ? _buildLoadingScreen()
          : _buildCheckoutContent(cartService, cartTotal, deliveryCharge, grandTotal),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
          ),
          SizedBox(height: 20),
          Text(
            'Processing your order...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutContent(
    CartService cartService,
    double cartTotal,
    double deliveryCharge,
    double grandTotal,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress Indicator
          _buildProgressIndicator(),
          SizedBox(height: 20),
          
          // Order Summary
          _buildOrderSummary(cartService, cartTotal, deliveryCharge, grandTotal),
          SizedBox(height: 20),
          
          // Delivery Address Form
          _buildAddressForm(),
          SizedBox(height: 20),
          
          // Payment Method
          _buildPaymentMethod(),
          SizedBox(height: 30),
          
          // Terms and Conditions
          _buildTermsAndConditions(),
          SizedBox(height: 20),
          
          // Place Order Button
          _buildPlaceOrderButton(cartService),
          SizedBox(height: 10),
          
          // Help Text
          _buildHelpText(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.shopping_cart_checkout, color: Colors.green),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Complete your purchase',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Step 3 of 3',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.check_circle, color: Colors.green),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(
    CartService cartService,
    double cartTotal,
    double deliveryCharge,
    double grandTotal,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.receipt_long, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'ORDER SUMMARY',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            
            // Cart Items
            Container(
              constraints: BoxConstraints(maxHeight: 200),
              child: ListView.builder(
                shrinkWrap: true,
                physics: cartService.items.length > 3 
                    ? AlwaysScrollableScrollPhysics() 
                    : NeverScrollableScrollPhysics(),
                itemCount: cartService.items.length,
                itemBuilder: (context, index) {
                  final item = cartService.items[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            item.quantity.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 2),
                              // 🔴 FIXED: Changed 'weight' to 'quantity'
                              Text(
                                '${item.quantity} ${item.unit}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '₹${item.totalPrice.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            Divider(height: 24),
            
            // Price Breakdown
            _buildPriceRow('Subtotal', cartTotal),
            _buildPriceRow('Delivery Charges', deliveryCharge),
            _buildPriceRow('Packing Charges', 5.0),
            
            Divider(height: 16),
            
            // Grand Total
            Row(
              children: [
                Expanded(
                  child: Text(
                    'TOTAL PAYABLE',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
                Text(
                  '₹${grandTotal.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 8),
            Text(
              'Inclusive of all taxes',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text('₹${amount.toStringAsFixed(2)}'),
        ],
      ),
    );
  }

  Widget _buildAddressForm() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on_outlined, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    'DELIVERY ADDRESS',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey[800],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              
              _buildTextField(
                controller: _nameController,
                focusNode: _nameFocus,
                nextFocus: _phoneFocus,
                label: 'Full Name',
                hintText: 'Enter your full name',
                icon: Icons.person_outline,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  if (value.trim().split(' ').length < 2) {
                    return 'Please enter your full name';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 12),
              
              _buildTextField(
                controller: _phoneController,
                focusNode: _phoneFocus,
                nextFocus: _addressFocus,
                label: 'Phone Number',
                hintText: 'Enter 10-digit mobile number',
                icon: Icons.phone_android_outlined,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your phone number';
                  }
                  if (value.length != 10) {
                    return 'Please enter a valid 10-digit phone number';
                  }
                  if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
                    return 'Please enter a valid Indian phone number';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 12),
              
              _buildTextField(
                controller: _addressController,
                focusNode: _addressFocus,
                nextFocus: _cityFocus,
                label: 'Complete Address',
                hintText: 'House/Flat No, Building, Street, Area',
                icon: Icons.home_outlined,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your address';
                  }
                  if (value.trim().length < 10) {
                    return 'Please enter a complete address';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 12),
              
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _cityController,
                      focusNode: _cityFocus,
                      nextFocus: _pincodeFocus,
                      label: 'City',
                      hintText: 'Your city',
                      icon: Icons.location_city_outlined,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your city';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _pincodeController,
                      focusNode: _pincodeFocus,
                      label: 'Pincode',
                      hintText: '6-digit pincode',
                      icon: Icons.pin_drop_outlined,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter pincode';
                        }
                        if (value.length != 6) {
                          return 'Please enter a valid 6-digit pincode';
                        }
                        if (!RegExp(r'^[1-9][0-9]{5}$').hasMatch(value)) {
                          return 'Please enter a valid Indian pincode';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 12),
              
              _buildTextField(
                controller: _notesController,
                label: 'Delivery Instructions (Optional)',
                hintText: 'e.g., Call before delivery, Leave at security',
                icon: Icons.note_outlined,
                maxLines: 2,
              ),
              
              SizedBox(height: 16),
              
              // Save Address Option
              Row(
                children: [
                  Checkbox(
                    value: _saveAddress,
                    onChanged: (value) {
                      setState(() {
                        _saveAddress = value!;
                      });
                    },
                    activeColor: Colors.green,
                  ),
                  Expanded(
                    child: Text(
                      'Save this address for future orders',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 8),
              
              // Use Current Location Button
              if (_pincodeController.text.isEmpty)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _useCurrentLocation,
                    icon: Icon(Icons.my_location, size: 18),
                    label: Text('Use Current Location'),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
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

  Widget _buildTextField({
    required TextEditingController controller,
    FocusNode? focusNode,
    FocusNode? nextFocus,
    required String label,
    required String hintText,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: Icon(icon, color: Colors.green),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.green, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      validator: validator,
      textInputAction: nextFocus != null ? TextInputAction.next : TextInputAction.done,
      onFieldSubmitted: nextFocus != null ? (_) => nextFocus.requestFocus() : null,
    );
  }

  Widget _buildPaymentMethod() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.payment_outlined, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'PAYMENT METHOD',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            
            _buildPaymentOption(
              value: 'cash_on_delivery',
              title: 'Cash on Delivery',
              subtitle: 'Pay when you receive your order',
              icon: Icons.money_outlined,
            ),
            
            _buildPaymentOption(
              value: 'upi',
              title: 'UPI Payment',
              subtitle: 'Pay instantly using UPI apps',
              icon: Icons.qr_code_outlined,
            ),
            
            _buildPaymentOption(
              value: 'card',
              title: 'Credit/Debit Card',
              subtitle: 'Pay using your card',
              icon: Icons.credit_card_outlined,
            ),
            
            if (_paymentMethod == 'card')
              Padding(
                padding: EdgeInsets.only(top: 16, left: 8),
                child: Text(
                  'Card details will be collected after order confirmation',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: _paymentMethod == value ? Colors.green : Colors.grey[300]!,
          width: _paymentMethod == value ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(8),
        color: _paymentMethod == value ? Colors.green[50] : Colors.transparent,
      ),
      child: RadioListTile<String>(
        title: Row(
          children: [
            Icon(icon, color: Colors.green),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        value: value,
        groupValue: _paymentMethod,
        onChanged: (value) {
          setState(() {
            _paymentMethod = value!;
          });
        },
        activeColor: Colors.green,
        dense: true,
      ),
    );
  }

  Widget _buildTermsAndConditions() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: Colors.green, size: 18),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'By placing this order, you agree to our Terms of Service and Privacy Policy. '
              'FreshGrocer ensures 100% quality guarantee on all products.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceOrderButton(CartService cartService) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: cartService.items.isEmpty ? null : _placeOrder,
        child: _isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                'PLACE ORDER',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
          shadowColor: Colors.green.withOpacity(0.3),
        ),
      ),
    );
  }

  Widget _buildHelpText() {
    return Center(
      child: Column(
        children: [
          Text(
            'Need help? Call us at 1800-123-4567',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Service available 8 AM - 10 PM',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill all required fields correctly'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));
      
      final cartService = Provider.of<CartService>(context, listen: false);
      
      // Save address if requested
      if (_saveAddress) {
        // Save address logic here
        print('Address saved for future orders');
      }
      
      // Clear cart
      cartService.clearCart();
      
      // Show success dialog
      await _showOrderConfirmation();
      
    } catch (e) {
      _showErrorDialog('Failed to place order. Please try again.');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _showOrderConfirmation() async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Column(
          children: [
            Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 64,
            ),
            SizedBox(height: 16),
            Text(
              'Order Placed Successfully!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Your order has been confirmed and will be delivered within 2-3 hours.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Order ID: #${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              // 🔴 FIXED: Proper double pop navigation
              Navigator.of(context)
                ..pop()  // close dialog
                ..pop(); // go back to market
            },
            child: Text(
              'Continue Shopping',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // 🔴 FIXED: Proper double pop navigation
              Navigator.of(context)
                ..pop()  // close dialog
                ..pop(); // go back to market
              // In real app, you could navigate to order tracking screen here
            },
            child: Text('Track Order'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
          ),
        ],
        actionsAlignment: MainAxisAlignment.spaceBetween,
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red),
            SizedBox(width: 8),
            Text('Error'),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _useCurrentLocation() async {
    // In a real app, implement location fetching here
    setState(() {
      _cityController.text = 'Mumbai';
      _pincodeController.text = '400001';
      _addressController.text = 'Sample address fetched from location';
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Location fetched successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  double _calculateDeliveryCharge(double cartTotal) {
    if (cartTotal >= 500) return 0.0; // Free delivery above 500
    if (cartTotal >= 300) return 30.0; // Reduced delivery above 300
    return 50.0; // Standard delivery charge
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    _notesController.dispose();
    _nameFocus.dispose();
    _phoneFocus.dispose();
    _addressFocus.dispose();
    _cityFocus.dispose();
    _pincodeFocus.dispose();
    super.dispose();
  }
}