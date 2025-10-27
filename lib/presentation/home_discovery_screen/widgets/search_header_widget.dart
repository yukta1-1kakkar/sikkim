import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class SearchHeaderWidget extends StatelessWidget {
  final TextEditingController? searchController;
  final VoidCallback? onSearchTap;
  final VoidCallback? onLocationTap;
  final VoidCallback? onLanguageTap;
  final VoidCallback? onCategoryTap;
  final String? selectedLocation;
  final String? selectedLanguage;
  final String? selectedCategory;

  const SearchHeaderWidget({
    super.key,
    this.searchController,
    this.onSearchTap,
    this.onLocationTap,
    this.onLanguageTap,
    this.onCategoryTap,
    this.selectedLocation,
    this.selectedLanguage,
    this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSearchBar(theme, colorScheme),
          SizedBox(height: 2.h),
          _buildFilterChips(theme, colorScheme),
        ],
      ),
    );
  }

  Widget _buildSearchBar(ThemeData theme, ColorScheme colorScheme) {
    return GestureDetector(
      onTap: onSearchTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.w),
        decoration: BoxDecoration(
          color: colorScheme.outline.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: 'search',
              color: colorScheme.onSurfaceVariant,
              size: 20,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'Search monasteries, locations...',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 14.sp,
                ),
              ),
            ),
            CustomIconWidget(
              iconName: 'mic',
              color: colorScheme.onSurfaceVariant,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips(ThemeData theme, ColorScheme colorScheme) {
    return Row(
      children: [
        Expanded(
          child: _buildFilterChip(
            theme,
            colorScheme,
            'location_on',
            selectedLocation ?? 'Location',
            onLocationTap,
            selectedLocation != null,
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: _buildFilterChip(
            theme,
            colorScheme,
            'language',
            selectedLanguage ?? 'Language',
            onLanguageTap,
            selectedLanguage != null,
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: _buildFilterChip(
            theme,
            colorScheme,
            'category',
            selectedCategory ?? 'Category',
            onCategoryTap,
            selectedCategory != null,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(
    ThemeData theme,
    ColorScheme colorScheme,
    String iconName,
    String label,
    VoidCallback? onTap,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.w),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
              size: 16,
            ),
            SizedBox(width: 1.w),
            Flexible(
              child: Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                  fontSize: 11.sp,
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isSelected) ...[
              SizedBox(width: 1.w),
              CustomIconWidget(
                iconName: 'close',
                color: colorScheme.primary,
                size: 14,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
