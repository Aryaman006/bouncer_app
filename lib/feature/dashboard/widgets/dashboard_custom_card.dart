import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/d360_gradients.dart';

class TopCardItem extends StatelessWidget {
  final Color cardColor;      // kept for API compat — used as accent tint
  final String amount;
  final String title;
  final double? height;
  final String iconData;
  final Color? curveColor;    // kept for API compat
  final VoidCallback? onTap;

  const TopCardItem({
    super.key,
    this.curveColor,
    required this.amount,
    required this.title,
    required this.cardColor,
    this.height,
    required this.iconData,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;

    // Use the passed cardColor as a subtle tint, not the raw fill
    final accentColor = cardColor;
    final bgColor = isDark ? D360Colors.darkCard : Colors.white;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: height ?? 100,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: accentColor.withValues(alpha: isDark ? 0.35 : 0.22),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: accentColor.withValues(alpha: isDark ? 0.18 : 0.10),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Subtle accent arc in bottom-right corner
              Positioned(
                right: -18,
                bottom: -18,
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accentColor.withValues(alpha: isDark ? 0.12 : 0.08),
                  ),
                ),
              ),
              // Left accent bar
              Positioned(
                left: 0,
                top: 16,
                bottom: 16,
                child: Container(
                  width: 3,
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(4),
                    ),
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      amount,
                      style: robotoBold.copyWith(
                        fontSize: Dimensions.fontSizeExtraLarge,
                        color: accentColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .color!
                            .withValues(alpha: 0.65),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Tap arrow indicator for tappable cards
              if (onTap != null)
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 11,
                    color: accentColor.withValues(alpha: 0.6),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
