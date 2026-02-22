import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:slay_queen/features/app_route.dart';
import 'package:slay_queen/features/register/presentation/pages/registrasi_page.dart';

import 'injection_container.dart' as di;
import 'features/register/presentation/bloc/register_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
 Widget build(BuildContext context) {
  return BlocProvider(
    create: (_) => di.sl<RegisterBloc>(),
    child: MaterialApp.router(
      routerConfig: appRouter,
    ),
  );
}
}