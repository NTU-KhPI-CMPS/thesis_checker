import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thesis_checker/core/localization/app_localization_bloc.dart';
import 'package:thesis_checker/core/theme/theme_cubit.dart';
import 'package:thesis_checker/data/repositories/analysis_repository.dart';
import 'package:thesis_checker/data/repositories/application_preferences_repository.dart';
import 'package:thesis_checker/data/services/runner_java_service.dart';
import 'package:thesis_checker/data/services/thesis_checker_service.dart';
import 'package:thesis_checker/features/home/bloc/file_bloc.dart';
import 'package:thesis_checker/features/loading_analysis/bloc/analysis_bloc.dart';
import 'package:thesis_checker/features/result/cubit/result_cubit.dart';
import 'package:thesis_checker/features/modal_windows/cubit/check_selection_cubit.dart';

GetIt getIt = GetIt.instance;

Future<void> setupLocator() async {
  // init additional lib's
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // init services
  getIt.registerSingleton<ThesisCheckerService>(ThesisCheckerService());
  getIt.registerSingleton<RunnerJavaService>(RunnerJavaService(
      checkerService: getIt<ThesisCheckerService>()));

  // init repositories
  getIt.registerSingleton<AnalysisRepository>(AnalysisRepository(
      runnerJavaService: getIt<RunnerJavaService>()));
  getIt.registerSingleton<ApplicationPreferencesRepository>(
      ApplicationPreferencesRepository(getIt<SharedPreferences>()));

  // init BLoC's and Cubit's
  getIt.registerSingleton<ThemeCubit>(ThemeCubit(
      getIt<ApplicationPreferencesRepository>()));
  getIt.registerSingleton<ResultCubit>(ResultCubit());
  getIt.registerSingleton<CheckSelectionCubit>(CheckSelectionCubit(
      getIt<ApplicationPreferencesRepository>()));

  getIt.registerSingleton<FileBloc>(FileBloc());
  getIt.registerSingleton<AppLocalizationBloc>(AppLocalizationBloc(
      appPreferences: getIt<ApplicationPreferencesRepository>()));
  getIt.registerSingleton<AnalysisBloc>(AnalysisBloc(
      analysisRepository: getIt<AnalysisRepository>(),
      resultCubit: getIt<ResultCubit>()));
}
