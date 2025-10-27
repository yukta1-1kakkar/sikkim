import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/booking_calendar_widget.dart';
import './widgets/booking_success_widget.dart';
import './widgets/booking_summary_widget.dart';
import './widgets/contact_form_widget.dart';
import './widgets/payment_widget.dart';
import './widgets/time_slot_widget.dart';

class BookingFlowScreen extends StatefulWidget {
  const BookingFlowScreen({super.key});

  @override
  State<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends State<BookingFlowScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late TabController _tabController;

  int _currentStep = 0;
  final int _totalSteps = 4;

  // Booking data
  DateTime? _selectedDate;
  String? _selectedTimeSlot;
  int _visitorCount = 1;
  Map<String, String> _contactInfo = {};
  String _selectedPaymentMethod = '';
  Map<String, String> _validationErrors = {};
  String? _bookingId;

  // Mock unavailable dates
  final List<DateTime> _unavailableDates = [
    DateTime.now().add(const Duration(days: 5)),
    DateTime.now().add(const Duration(days: 12)),
    DateTime.now().add(const Duration(days: 18)),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _tabController = TabController(length: _totalSteps, vsync: this);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  bool _canProceedToNextStep() {
    switch (_currentStep) {
      case 0:
        return _selectedDate != null && _selectedTimeSlot != null;
      case 1:
        return _validateContactForm();
      case 2:
        return _selectedPaymentMethod.isNotEmpty;
      case 3:
        return true;
      default:
        return false;
    }
  }

  bool _validateContactForm() {
    _validationErrors.clear();

    final name = _contactInfo['name']?.trim() ?? '';
    final phone = _contactInfo['phone']?.trim() ?? '';
    final email = _contactInfo['email']?.trim() ?? '';

    if (name.isEmpty || name.length < 2) {
      _validationErrors['name'] = 'Name is required (min 2 characters)';
    }

    if (phone.isEmpty) {
      _validationErrors['phone'] = 'Phone number is required';
    } else {
      final phoneRegex = RegExp(r'^[6-9]\d{9}$');
      if (!phoneRegex.hasMatch(phone.replaceAll(RegExp(r'[\s\-\(\)]'), ''))) {
        _validationErrors['phone'] =
            'Enter a valid 10-digit Indian mobile number';
      }
    }

    if (email.isEmpty) {
      _validationErrors['email'] = 'Email is required';
    } else {
      final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
      if (!emailRegex.hasMatch(email)) {
        _validationErrors['email'] = 'Enter a valid email address';
      }
    }

    return _validationErrors.isEmpty;
  }

  void _nextStep() {
    if (_canProceedToNextStep() && _currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      _tabController.animateTo(_currentStep);
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      _tabController.animateTo(_currentStep);
    }
  }

  void _onPaymentProcessed() {
    // Generate booking ID
    _bookingId =
        'MNS${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

    setState(() {
      _currentStep++;
    });
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onBookingComplete() {
    Navigator.pushReplacementNamed(context, '/home-discovery-screen');
  }

  List<String> get _stepTitles => [
        'Select Date & Time',
        'Contact Details',
        'Payment',
        'Confirmation',
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          _stepTitles[_currentStep],
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: _currentStep > 0
            ? IconButton(
                icon: CustomIconWidget(
                  iconName: 'arrow_back_ios',
                  color: colorScheme.onSurface,
                  size: 20,
                ),
                onPressed: _previousStep,
                tooltip: 'Back',
              )
            : IconButton(
                icon: CustomIconWidget(
                  iconName: 'close',
                  color: colorScheme.onSurface,
                  size: 24,
                ),
                onPressed: () => Navigator.pop(context),
                tooltip: 'Cancel booking',
              ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 4.w, top: 2.h),
            child: Text(
              '${_currentStep + 1}/$_totalSteps',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_currentStep + 1) / _totalSteps,
            backgroundColor: colorScheme.outline.withValues(alpha: 0.2),
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
            minHeight: 2,
          ),
        ),
      ),
      body: Column(
        children: [
          // Step Indicator
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Row(
              children: List.generate(_totalSteps, (index) {
                final isActive = index <= _currentStep;
                final isCurrent = index == _currentStep;

                return Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: isActive
                                ? colorScheme.primary
                                : colorScheme.outline.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      if (index < _totalSteps - 1) SizedBox(width: 2.w),
                    ],
                  ),
                );
              }),
            ),
          ),

          // Page Content
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                // Step 1: Date & Time Selection
                SingleChildScrollView(
                  child: Column(
                    children: [
                      BookingCalendarWidget(
                        selectedDate: _selectedDate,
                        onDateSelected: (date) {
                          setState(() {
                            _selectedDate = date;
                            _selectedTimeSlot =
                                null; // Reset time slot when date changes
                          });
                        },
                        unavailableDates: _unavailableDates,
                      ),
                      TimeSlotWidget(
                        selectedTimeSlot: _selectedTimeSlot,
                        onTimeSlotSelected: (timeSlot) {
                          setState(() {
                            _selectedTimeSlot = timeSlot;
                          });
                        },
                        selectedDate: _selectedDate,
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),

                // Step 2: Contact Information & Summary
                SingleChildScrollView(
                  child: Column(
                    children: [
                      BookingSummaryWidget(
                        selectedDate: _selectedDate,
                        selectedTimeSlot: _selectedTimeSlot,
                        visitorCount: _visitorCount,
                        onVisitorCountChanged: (count) {
                          setState(() {
                            _visitorCount = count;
                          });
                        },
                      ),
                      ContactFormWidget(
                        contactInfo: _contactInfo,
                        onContactInfoChanged: (info) {
                          setState(() {
                            _contactInfo = info;
                            _validationErrors.clear();
                          });
                        },
                        validationErrors: _validationErrors,
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),

                // Step 3: Payment
                SingleChildScrollView(
                  child: Column(
                    children: [
                      PaymentWidget(
                        totalAmount: _getTotalAmount(),
                        selectedPaymentMethod: _selectedPaymentMethod,
                        onPaymentMethodChanged: (method) {
                          setState(() {
                            _selectedPaymentMethod = method;
                          });
                        },
                        onPaymentProcessed: _onPaymentProcessed,
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),

                // Step 4: Success/Confirmation
                SingleChildScrollView(
                  child: BookingSuccessWidget(
                    bookingId: _bookingId ?? 'MNS000000',
                    visitDate: _selectedDate ?? DateTime.now(),
                    timeSlot: _selectedTimeSlot ?? 'morning',
                    visitorCount: _visitorCount,
                    totalAmount: _getTotalAmount(),
                    onWhatsAppNotification: () {
                      // Handle WhatsApp notification setup
                    },
                    onCalendarAdd: () {
                      // Handle calendar integration
                    },
                    onDone: _onBookingComplete,
                  ),
                ),
              ],
            ),
          ),

          // Bottom Action Bar
          if (_currentStep < 3)
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    if (_currentStep > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _previousStep,
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 3.w),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Back',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    if (_currentStep > 0) SizedBox(width: 4.w),
                    Expanded(
                      flex: _currentStep == 0 ? 1 : 2,
                      child: ElevatedButton(
                        onPressed: _canProceedToNextStep() ? _nextStep : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 3.w),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          _currentStep == 2 ? 'Proceed to Payment' : 'Continue',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  int _getTotalAmount() {
    final basePrices = {
      'morning': 199,
      'afternoon': 249,
      'evening': 299,
    };
    final basePrice = basePrices[_selectedTimeSlot] ?? 0;
    return basePrice * _visitorCount;
  }
}
