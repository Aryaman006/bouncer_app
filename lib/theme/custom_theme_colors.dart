import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';

class CustomThemeColors extends ThemeExtension<CustomThemeColors> {
  final Map<String, Color> buttonBackgroundColorMap;
  final Map<String, Color> buttonTextColorMap;
  final Color error;
  final Color success;
  final Color info;
  final Color warning;
  final Color cardColor;
  final List<BoxShadow>? shadow;
  final List<BoxShadow>? lightShadow;
  final List<BoxShadow>? cardShadow;
  final List<BoxShadow>? cardBottomShadow;
  final Color? earningStatisticBorderColor;

  const CustomThemeColors({
    required this.buttonBackgroundColorMap,
    required this.buttonTextColorMap,
    required this.error,
    required this.success,
    required this.info,
    required this.warning,
    required this.cardColor,
    required this.shadow,
    required this.lightShadow,
    required this.cardShadow,
    required this.cardBottomShadow,
    required this.earningStatisticBorderColor,
  });

  factory CustomThemeColors.light() => CustomThemeColors(
    buttonBackgroundColorMap: const {
      'pending': Color(0x457bc2f6),
      'accepted': Color(0x499ad0fb),
      'ongoing': Color(0x629ac5f8),
      'completed': Color(0x5faff4c1),
      'settled': Color(0x6e93b347),
      'canceled': Color(0x51F6A9A9),
      'approved': Color(0x80356e4c),
      'expired': Color(0x8C7C3B3B),
      'running': Color(0x793c4fd8),
      'denied': Color(0x666e3737),
      'paused': Color(0xff0461A5),
      'resumed': Color(0x6f2f5e41),
      'resume': Color(0x8e387c54),
      'subscription_purchase': Color(0x3cecc98d),
      'subscription_renew': Color(0x1d6bf5a2),
      'subscription_shift': Color(0x452599ee),
      'subscription_refund': Color(0x1dc97eee),
    },
    buttonTextColorMap: const {
      'pending': Color(0xffB8960C),
      'accepted': Color(0xff2B95FF),
      'ongoing': D360Colors.goldDark,
      'completed': Color(0xff03b158),
      'settled': Color(0xf57b9826),
      'canceled': Color(0xfff44747),
      'approved': Color(0xff16B559),
      'expired': Color(0xff9ca8af),
      'running': Color(0xffF57F17),
      'denied': Color(0xffFF3737),
      'paused': Color(0xff0461A5),
      'resumed': Color(0xff16B559),
      'resume': Color(0xff16B559),
      'subscription_purchase': Color(0xffe7680a),
      'subscription_renew': Color(0xff16B559),
      'subscription_shift': Color(0xff0461A5),
      'subscription_refund': Color(0xffba4af8),
    },
    error: D360Colors.error,
    success: D360Colors.success,
    info: D360Colors.info,
    warning: D360Colors.warning,
    cardColor: const Color(0xffFCFAF6),
    shadow: [
      BoxShadow(
        offset: const Offset(0, 1),
        blurRadius: 2,
        color: Colors.black.withValues(alpha: 0.15),
      ),
    ],
    lightShadow: const [
      BoxShadow(
        offset: Offset(0, 1),
        blurRadius: 3,
        spreadRadius: 1,
        color: Color(0x20D6D8E6),
      ),
    ],
    cardShadow: const [
      BoxShadow(
        color: D360Colors.goldGlow,
        blurRadius: 8,
        offset: Offset(0, 2),
        spreadRadius: 1,
      ),
    ],
    cardBottomShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.05),
        offset: const Offset(0, 3),
        blurRadius: 5,
      ),
    ],
    earningStatisticBorderColor: const Color(0xffEFF1F4),
  );

  factory CustomThemeColors.dark() => const CustomThemeColors(
    buttonBackgroundColorMap: {
      'pending': Color(0x457bc2f6),
      'accepted': Color(0x499ad0fb),
      'ongoing': Color(0x629ac5f8),
      'completed': Color(0x5faff4c1),
      'settled': Color(0x6e93b347),
      'canceled': Color(0x51F6A9A9),
      'approved': Color(0x80356e4c),
      'expired': Color(0x8C7C3B3B),
      'running': Color(0x793c4fd8),
      'denied': Color(0x666e3737),
      'paused': Color(0xff0461A5),
      'resumed': Color(0x6f2f5e41),
      'resume': Color(0x8e387c54),
      'subscription_purchase': Color(0x3cecc98d),
      'subscription_renew': Color(0x1d6bf5a2),
      'subscription_shift': Color(0x452599ee),
      'subscription_refund': Color(0x1dc97eee),
    },
    buttonTextColorMap: {
      'pending': Color(0xffB8960C),
      'accepted': Color(0xff2B95FF),
      'ongoing': D360Colors.goldDark,
      'completed': Color(0xff03b158),
      'settled': Color(0xf57b9826),
      'canceled': Color(0xfff44747),
      'approved': Color(0xff16B559),
      'expired': Color(0xff9ca8af),
      'running': Color(0xffF57F17),
      'denied': Color(0xffFF3737),
      'paused': Color(0xff0461A5),
      'resumed': Color(0xff16B559),
      'resume': Color(0xff16B559),
      'subscription_purchase': Color(0xffe7680a),
      'subscription_renew': Color(0xff16B559),
      'subscription_shift': Color(0xff0461A5),
      'subscription_refund': Color(0xffba4af8),
    },
    error: D360Colors.error,
    success: D360Colors.success,
    info: D360Colors.info,
    warning: D360Colors.warning,
    cardColor: D360Colors.darkCard,
    shadow: null,
    lightShadow: null,
    cardShadow: [
      BoxShadow(
        color: D360Colors.goldGlow,
        blurRadius: 8,
        spreadRadius: 1,
        offset: Offset(0, 2),
      ),
    ],
    cardBottomShadow: [
      BoxShadow(color: D360Colors.goldGlow, blurRadius: 8),
    ],
    earningStatisticBorderColor: Color(0xff252d39),
  );

  @override
  CustomThemeColors copyWith({
    Map<String, Color>? buttonBackgroundColorMap,
    Map<String, Color>? buttonTextColorMap,
  }) {
    return CustomThemeColors(
      buttonBackgroundColorMap: buttonBackgroundColorMap ?? this.buttonBackgroundColorMap,
      buttonTextColorMap: buttonTextColorMap ?? this.buttonTextColorMap,
      error: error,
      success: success,
      info: info,
      warning: warning,
      cardColor: cardColor,
      shadow: shadow,
      lightShadow: lightShadow,
      cardShadow: cardShadow,
      cardBottomShadow: cardBottomShadow,
      earningStatisticBorderColor: earningStatisticBorderColor,
    );
  }

  @override
  CustomThemeColors lerp(ThemeExtension<CustomThemeColors>? other, double t) {
    if (other is! CustomThemeColors) return this;
    return CustomThemeColors(
      buttonBackgroundColorMap: buttonBackgroundColorMap,
      buttonTextColorMap: buttonTextColorMap,
      error: error,
      success: success,
      info: info,
      warning: warning,
      cardColor: cardColor,
      shadow: shadow,
      lightShadow: lightShadow,
      cardShadow: cardShadow,
      cardBottomShadow: cardBottomShadow,
      earningStatisticBorderColor: earningStatisticBorderColor,
    );
  }
}
