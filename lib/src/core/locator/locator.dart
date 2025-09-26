// import 'package:app/features/data/source/remote_data/calls_remote_data/calls_remote_data.dart';
// import 'package:app/features/domain/base_reposatories/calls/calls_base_rebo.dart';
// import 'package:app/features/domain/base_reposatories/calls/wep_rtc_rebo.dart';

// import 'package:app/features/domain/usecases/calls/calls_use_case.dart';
// import 'package:app/features/presentaion/views/controllers/blocs/calls_bloc/calls_bloc.dart';

import 'package:get_it/get_it.dart';
import 'package:todofirst/src/features/data/data_source/localdb/tasks_local_db.dart';

GetIt locator = GetIt.instance;

Future<void> setUp() async {
  final GetIt sl = locator;

  //bloc
//   sl.registerFactory(() => AuthBloc(
//         sl(),
//         sl(),
//       ));

//   //usecases
//   sl.registerLazySingleton(
//     () => LoginEmailAndPasswordUseCase(sl()),
//   );

//   sl.registerLazySingleton(
//     () => SignUpEmailAndPasswordUseCase(sl()),
//   );
// //rebo
//   sl.registerLazySingleton<AuthMainRepo>(
//     () => AuthRebo(
//       sl(),
//     ),
//   );
//   //external services
//   sl.registerLazySingleton<AuthRemoteData>(() => AuthFireBase(
//         sl(),
//       ));
//   sl.registerSingleton<FireBaseService>(FireBaseService());
//   sl.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
//   sl.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);

  sl.registerSingleton<CachLocalDb>(CachLocal());
}
