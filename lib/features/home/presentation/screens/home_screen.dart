import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/features/home/presentation/widgets/recent_scans.dart';
import 'package:fishing_assistant/features/recognition/presentation/bloc/recognition_history_cubit.dart';
import 'package:fishing_assistant/features/weather/presentation/bloc/weather_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/fishing_assistant_app_bar.dart';
import '../../../recognition/domain/entities/recognition_result.dart';
import '../widgets/identify_fish_species.dart';
import '../widgets/services_grid.dart';
import '../../../weather/presentation/widgets/today_weather_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FishingAssistantAppBar(),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => context.read<WeatherCubit>().refresh(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              spacing: 1,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TodayWeatherCard(),
                IdentifyFishSpecies(
                  onPickFromGallery: () => context.push(
                    AppRoutes.recognition,
                    extra: ImageSource.gallery,
                  ),
                  onTakePhoto: () => context.push(
                    AppRoutes.recognition,
                    extra: ImageSource.camera,
                  ),
                ),
                const SizedBox(height: 11),
                ServicesGrid(
                  onSpawningTap: () => context.push(AppRoutes.spawning),
                  onWeightCalcTap: () => context.push(AppRoutes.weightCalc),
                  onSpeciesTap: () => context.push(AppRoutes.species),
                  onTrophiesTap: () => context.push(AppRoutes.trophies),
                ),
                const SizedBox(height: 11),

                BlocProvider(
                  create: (_) => GetIt.instance<RecognitionHistoryCubit>(),
                  child: RecentScans(
                    onItemPressed: (RecognitionResult result) {
                      context.push(AppRoutes.recognition, extra: result);
                    },
                    onShowAllPressed: () {
                      context.push(AppRoutes.recognitionHistory);
                    },
                  ),
                ),

                const SizedBox(height: 17),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
