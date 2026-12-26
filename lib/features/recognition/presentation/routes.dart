import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../domain/entities/recognition_result.dart';
import 'bloc/recognition_cubit.dart';
import 'bloc/recognition_history_cubit.dart';
import 'screens/recognition_history_screen.dart';
import 'screens/recognition_screen.dart';

class RecognitionRoutes {
  static const path = AppRoutes.recognition;
  static const historyPath = AppRoutes.recognitionHistory;

  static List<RouteBase> get routes => [
    GoRoute(
      path: path,
      builder: (context, state) {
        return BlocProvider(
          create: (_) {
            final cubit = GetIt.instance<RecognitionCubit>();
            return switch (state.extra) {
              RecognitionResult result =>
                cubit..showSavedResult(result),
              ImageSource source => cubit..recognizeFish(source),
              _ => cubit,
            };
          },
          child: const RecognitionScreen(),
        );
      },
    ),

    GoRoute(
      path: historyPath,
      builder: (context, state) => BlocProvider(
        create: (_) =>
            GetIt.instance<RecognitionHistoryCubit>()..updateLimit(1000),
        child: const RecognitionHistoryScreen(),
      ),
    ),
  ];
}
