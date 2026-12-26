import 'package:flutter/widgets.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';

import '../../domain/entities/moon_phase.dart';

extension MoonPhaseL10n on MoonPhase {
  String getTitle(BuildContext context) => switch (this) {
    MoonPhase.newMoon => context.translations.moonPhaseNewMoon,
    MoonPhase.waxingCrescent => context.translations.moonPhaseWaxingCrescent,
    MoonPhase.firstQuarter => context.translations.moonPhaseFirstQuarter,
    MoonPhase.waxingGibbous => context.translations.moonPhaseWaxingGibbous,
    MoonPhase.fullMoon => context.translations.moonPhaseFullMoon,
    MoonPhase.waningGibbous => context.translations.moonPhaseWaningGibbous,
    MoonPhase.thirdQuarter => context.translations.moonPhaseThirdQuarter,
    MoonPhase.waningCrescent => context.translations.moonPhaseWaningCrescent,
  };
}
