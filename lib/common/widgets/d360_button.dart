import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/d360_gradients.dart';
import 'package:d360captain/common/widgets/d360_tappable.dart';

enum D360ButtonVariant { primary, secondary }

class D360Button extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final D360ButtonVariant variant;
  final double height;
  final Widget? leading;

  const D360Button({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading = false,
    this.variant = D360ButtonVariant.primary,
    this.height = 52,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final isPrimary = variant == D360ButtonVariant.primary;
    final goldColor = Theme.of(context).primaryColor;

    final labelStyle = GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      letterSpacing: 0.5,
      color: isPrimary ? Colors.black : goldColor,
    );

    final content = isLoading
        ? SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(
                isPrimary ? Colors.black : goldColor,
              ),
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 8)],
              Text(label, style: labelStyle),
            ],
          );

    return D360Tappable(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: isPrimary ? D360Gradients.gold : null,
          color: isPrimary ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isPrimary
              ? null
              : Border.all(color: goldColor, width: 1.5),
          boxShadow: isPrimary
              ? const [BoxShadow(color: D360Colors.goldGlow, blurRadius: 12, offset: Offset(0, 4))]
              : null,
        ),
        child: content,
      ),
    );
  }
}
