import 'package:flutter/material.dart';
import 'package:flow/core/theme.dart';

class GreetingHeader extends StatelessWidget {
  final String name;
  const GreetingHeader({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, $name',
          style: AppTheme.headingStyle.copyWith(
            color: isDark ? AppColors.darkTextMain : AppColors.lightTextMain,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'What do you want to focus on today?',
          style: AppTheme.subHeadingStyle.copyWith(
            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }
}

class SearchInputField extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTrailingIconPressed;

  const SearchInputField({
    super.key,
    required this.hintText,
    this.onSubmitted,
    this.onTrailingIconPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : Colors.white,
              borderRadius: BorderRadius.circular(AppTheme.borderRadius),
              border: Border.all(
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
              ),
              boxShadow: isDark ? [] : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              onSubmitted: onSubmitted,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTheme.subHeadingStyle.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ),
        if (onTrailingIconPressed != null) ...[
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onTrailingIconPressed,
            child: Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                borderRadius: BorderRadius.circular(AppTheme.borderRadius),
                border: Border.all(
                  color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                ),
              ),
              child: Icon(
                Icons.tune_outlined,
                color: isDark ? AppColors.darkTextMain : AppColors.lightTextMain,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class ModernCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const ModernCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.borderRadius),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(20),
          child: child,
        ),
      ),
    );
  }
}
