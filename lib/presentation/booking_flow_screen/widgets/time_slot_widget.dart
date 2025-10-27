import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class TimeSlotWidget extends StatefulWidget {
  final String? selectedTimeSlot;
  final Function(String) onTimeSlotSelected;
  final DateTime? selectedDate;

  const TimeSlotWidget({
    super.key,
    this.selectedTimeSlot,
    required this.onTimeSlotSelected,
    this.selectedDate,
  });

  @override
  State<TimeSlotWidget> createState() => _TimeSlotWidgetState();
}

class _TimeSlotWidgetState extends State<TimeSlotWidget> {
  String? _selectedSlot;

  final List<Map<String, dynamic>> _timeSlots = [
    {
      'id': 'morning',
      'title': 'Morning Session',
      'time': '6:00 AM - 10:00 AM',
      'capacity': 25,
      'available': 18,
      'description': 'Experience morning prayers and meditation',
    },
    {
      'id': 'afternoon',
      'title': 'Afternoon Session',
      'time': '2:00 PM - 5:00 PM',
      'capacity': 30,
      'available': 22,
      'description': 'Guided tour and cultural activities',
    },
    {
      'id': 'evening',
      'title': 'Evening Session',
      'time': '6:00 PM - 8:00 PM',
      'capacity': 20,
      'available': 5,
      'description': 'Evening prayers and sunset views',
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedSlot = widget.selectedTimeSlot;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (widget.selectedDate == null) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: 'schedule',
              color: colorScheme.onSurfaceVariant,
              size: 32,
            ),
            SizedBox(height: 2.h),
            Text(
              'Select a date first',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Please choose your visit date to see available time slots',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'schedule',
                  color: colorScheme.primary,
                  size: 20,
                ),
                SizedBox(width: 2.w),
                Text(
                  'Select Time Slot',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _timeSlots.length,
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemBuilder: (context, index) {
              final slot = _timeSlots[index];
              final isSelected = _selectedSlot == slot['id'];
              final isAvailable = (slot['available'] as int) > 0;

              return GestureDetector(
                onTap: isAvailable
                    ? () {
                        setState(() {
                          _selectedSlot = slot['id'] as String;
                        });
                        widget.onTimeSlotSelected(slot['id'] as String);
                      }
                    : null,
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colorScheme.primary.withValues(alpha: 0.1)
                        : colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? colorScheme.primary
                          : isAvailable
                              ? colorScheme.outline.withValues(alpha: 0.2)
                              : colorScheme.error.withValues(alpha: 0.3),
                      width: isSelected ? 2 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: colorScheme.primary.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  slot['title'] as String,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: isAvailable
                                        ? colorScheme.onSurface
                                        : colorScheme.onSurface
                                            .withValues(alpha: 0.5),
                                  ),
                                ),
                                SizedBox(height: 0.5.h),
                                Text(
                                  slot['time'] as String,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: isAvailable
                                        ? colorScheme.onSurfaceVariant
                                        : colorScheme.onSurfaceVariant
                                            .withValues(alpha: 0.5),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 2.w,
                                  vertical: 0.5.h,
                                ),
                                decoration: BoxDecoration(
                                  color: isAvailable
                                      ? colorScheme.tertiary
                                          .withValues(alpha: 0.1)
                                      : colorScheme.error
                                          .withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  isAvailable
                                      ? '${slot['available']} spots left'
                                      : 'Fully booked',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: isAvailable
                                        ? colorScheme.tertiary
                                        : colorScheme.error,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 0.5.h),
                              Text(
                                'of ${slot['capacity']} total',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant
                                      .withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        slot['description'] as String,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isAvailable
                              ? colorScheme.onSurfaceVariant
                              : colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.5),
                        ),
                      ),
                      if (isSelected) ...[
                        SizedBox(height: 1.h),
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'check_circle',
                              color: colorScheme.primary,
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              'Selected',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
