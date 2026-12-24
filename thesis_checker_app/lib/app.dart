import 'package:flutter/material.dart';
import 'package:thesis_checker/app_view.dart';
import 'package:thesis_checker/core/di/injection_container.dart';
import 'package:thesis_checker/core/localization/app_localization_bloc.dart';
import 'package:thesis_checker/core/theme/theme_cubit.dart';
import 'package:thesis_checker/features/home/bloc/file_bloc.dart';
import 'package:thesis_checker/features/loading_analysis/bloc/analysis_bloc.dart';
import 'package:thesis_checker/features/result/cubit/result_cubit.dart';
import 'package:thesis_checker/features/modal_windows/cubit/check_selection_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Top-level app widget that injects global dependencies.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:  (_) => getIt<ThemeCubit>(),
        ),
        BlocProvider(
          create: (_) => getIt<AppLocalizationBloc>(),
        ),
        BlocProvider(
          create: (_) => getIt<FileBloc>(),
        ),
        BlocProvider(
          create: (_) => getIt<ResultCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt<AnalysisBloc>()
        ),
        BlocProvider(
          create: (_) => getIt<CheckSelectionCubit>(),
        ),
      ],
      child: const AppView(),
    );
  }
}
