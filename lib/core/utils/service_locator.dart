import 'package:banky/core/services/api_service.dart';
import 'package:banky/core/utils/app_string.dart';
import 'package:banky/core/utils/local_storage.dart';
import 'package:banky/features/appointments/presentation/manager/appointments_cubit.dart';
import 'package:banky/features/reservation/data/data_sources/reservation_remote_data_source.dart';
import 'package:banky/features/reservation/data/repo/reservation_repository.dart';
import 'package:banky/features/reservation/presentation/manager/appointment_selection_cubit.dart';
import 'package:banky/features/reservation/presentation/manager/booking_review_cubit.dart';
import 'package:banky/features/reservation/presentation/manager/booking_success_cubit.dart';
import 'package:banky/features/reservation/presentation/manager/branch_selection_cubit.dart';
import 'package:banky/features/reservation/presentation/manager/service_selection_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

final locator = GetIt.instance;

Future<void> setupLocator({Logger? logger}) async {
  locator.registerSingleton<Logger>(
    logger ??
        Logger(
          printer: PrettyPrinter(
            methodCount: 0,
            errorMethodCount: 5,
            lineLength: 80,
            colors: true,
            printEmojis: true,
          ),
        ),
  );

  final dio = Dio()
    ..interceptors.add(
      LogInterceptor(
        request: true,
        responseBody: true,
        requestBody: true,
        requestHeader: true,
        responseHeader: true,
        error: true,
        logPrint: (object) => locator<Logger>().d(object),
      ),
    );

  locator.registerSingleton<Dio>(dio);

  locator.registerSingleton<ApiService>(
    ApiService(
      locator<Dio>(),
      logger: locator<Logger>(),
      baseUrl: AppString.baseUrl,
    ),
  );

  locator.registerSingleton<LocalStorage>(
    await LocalStorage.init(logger: locator<Logger>()),
  );

  locator.registerLazySingleton<ReservationRemoteDataSource>(
    () => ReservationRemoteDataSourceImpl(apiService: locator<ApiService>()),
  );

  locator.registerLazySingleton<ReservationRepository>(
    () => ReservationRepositoryImpl(
      remoteDataSource: locator<ReservationRemoteDataSource>(),
      localStorage: locator<LocalStorage>(),
    ),
  );

  locator.registerFactory<BranchSelectionCubit>(
    () => BranchSelectionCubit(
      reservationRepository: locator<ReservationRepository>(),
    ),
  );

  locator.registerFactory<ServiceSelectionCubit>(
    () => ServiceSelectionCubit(
      reservationRepository: locator<ReservationRepository>(),
    ),
  );

  locator.registerFactory<AppointmentSelectionCubit>(
    () => AppointmentSelectionCubit(
      reservationRepository: locator<ReservationRepository>(),
    ),
  );

  locator.registerFactory<BookingReviewCubit>(
    () => BookingReviewCubit(
      reservationRepository: locator<ReservationRepository>(),
    ),
  );

  locator.registerFactory<BookingSuccessCubit>(
    () => BookingSuccessCubit(
      reservationRepository: locator<ReservationRepository>(),
    ),
  );

  locator.registerFactory<AppointmentsCubit>(
    () => AppointmentsCubit(
      reservationRepository: locator<ReservationRepository>(),
    ),
  );
}
