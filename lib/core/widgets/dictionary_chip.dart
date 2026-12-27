import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/entities/dictionary_item.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

class DictionaryChip extends StatelessWidget {
  const DictionaryChip({super.key, required this.item, this.iconColor});

  final DictionaryItem item;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final langCode = Localizations.localeOf(context).languageCode;
    final hasIcon = item.icon != null && item.icon!.isNotEmpty;

    return Container(
      padding: EdgeInsets.only(
        left: hasIcon ? 7 : 9,
        right: 9,
        top: 4.5,
        bottom: 4.5,
      ),
      decoration: BoxDecoration(
        color: context.colors.bgCard,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasIcon) ...[
            DictionaryIcon(
              iconCode: item.icon!,
              size: 15,
              color:
                  iconColor ?? context.colors.iconAccent,
            ),
            const SizedBox(width: 5),
          ],
          Text(
            item.label(langCode),
            style: TextStyle(
              color: context.colors.textPrimary.withValues(alpha: .8),
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class DictionaryIcon extends StatelessWidget {
  const DictionaryIcon({
    super.key,
    required this.iconCode,
    this.size = 16,
    this.color,
  });

  final String iconCode;
  final double size;
  final Color? color;

  static const _lucideIcons = <String, IconData>{
    // ── Рыба, существа и природа ──
    'fish': LucideIcons.fish,
    'worm': LucideIcons.worm,
    'bug': LucideIcons.bug,
    'snail': LucideIcons.snail,
    'shell': LucideIcons.shell,
    'bird': LucideIcons.bird,
    'rabbit': LucideIcons.rabbit,
    'feather': LucideIcons.feather,
    'bone': LucideIcons.bone,
    'flower_2': LucideIcons.flower2,
    'sprout': LucideIcons.sprout,
    'leaf': LucideIcons.leaf,
    'trees': LucideIcons.trees,

    // ── Еда, насадки, зерно и прикормки ──
    'wheat': LucideIcons.wheat,
    'beef': LucideIcons.beef,
    'cookie': LucideIcons.cookie,
    'croissant': LucideIcons.croissant,
    'egg': LucideIcons.egg,
    'apple': LucideIcons.apple,
    'cherry': LucideIcons.cherry,
    'utensils': LucideIcons.utensils,

    // ── Вода, течения и водоёмы ──
    'waves': LucideIcons.waves,
    'droplet': LucideIcons.droplet,
    'droplets': LucideIcons.droplets,
    'sailboat': LucideIcons.sailboat,
    'anchor': LucideIcons.anchor,
    'wind': LucideIcons.wind,
    'refresh_cw': LucideIcons.refreshCw,
    'compass': LucideIcons.compass,
    'navigation': LucideIcons.navigation,

    // ── Дно, грунт и рельеф ──
    'layers': LucideIcons.layers,
    'mountain': LucideIcons.mountain,
    'gem': LucideIcons.gem,
    'circle_dot': LucideIcons.circleDot,

    // ── Охота и поведение ──
    'swords': LucideIcons.swords,
    'crosshair': LucideIcons.crosshair,
    'zap': LucideIcons.zap,
    'arrow_down': LucideIcons.arrowDownToLine,
    'arrow_up': LucideIcons.arrowUpFromLine,
    'filter': LucideIcons.filter,

    // ── Время суток и зима ──
    'sunrise': LucideIcons.sunrise,
    'sun': LucideIcons.sun,
    'sunset': LucideIcons.sunset,
    'moon': LucideIcons.moon,
    'flame': LucideIcons.flame,
    'battery_low': LucideIcons.batteryLow,
    'snowflake': LucideIcons.snowflake,

    // ── Социальность и численность ──
    'user': LucideIcons.user,
    'users': LucideIcons.users,
    'grip': LucideIcons.grip,
    'layout_grid': LucideIcons.layoutGrid,

    // ── Охранный статус и МСОП ──
    'shield_check': LucideIcons.shieldCheck,
    'shield_alert': LucideIcons.shieldAlert,
    'map_pin': LucideIcons.mapPin,
    'ban': LucideIcons.ban,
    'triangle_alert': LucideIcons.triangleAlert,
    'siren': LucideIcons.siren,
    'help_circle': LucideIcons.circleHelp,

    // ── Снасти, приманки, сложность и размеры ──
    'sparkles': LucideIcons.sparkles,
    'disc': LucideIcons.disc,
    'smile': LucideIcons.smile,
    'gauge': LucideIcons.gauge,
    'target': LucideIcons.target,
    'trophy': LucideIcons.trophy,
    'ruler': LucideIcons.ruler,
  };

  @override
  Widget build(BuildContext context) {

    if (iconCode.startsWith('lucide:')) {
      final name = iconCode.substring(7);
      return Icon(
        _lucideIcons[name] ?? LucideIcons.tag,
        size: size,
        color: color,
      );
    }

    if (iconCode.startsWith('svg:')) {
      final assetPath = iconCode.substring(4);
      return SvgPicture.asset(
        assetPath,
        width: size,
        height: size,
        colorFilter: color != null
            ? ColorFilter.mode(color!, BlendMode.srcIn)
            : null,
      );
    }

    if (iconCode.startsWith('emoji:')) {
      final value = iconCode.substring(6).trim();
      if (_lucideIcons.containsKey(value)) {
        return Icon(_lucideIcons[value], size: size, color: color);
      }
      return Text(value, style: TextStyle(fontSize: size - 1, height: 1.0));
    }

    return const SizedBox.shrink();
  }
}
