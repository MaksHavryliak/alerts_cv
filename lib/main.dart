import 'package:alerts_cv/core/theme/app_theme.dart';
import 'package:alerts_cv/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:alerts_cv/generated/codegen_loader.g.dart';
import 'package:alerts_cv/core/di/injection.dart' as di;
import 'package:alerts_cv/core/widgets/restart_widget.dart';
import 'package:alerts_cv/router/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await dotenv.load(fileName: "secret.env");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await di.init();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('pl'), Locale('uk')],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      assetLoader: CodegenLoader(),
      child: RestartWidget(
        child: BlocProvider(
          create: (context) => di.sl<AuthBloc>(),
          child: Builder(
            builder: (context) {
              final authBloc = context.read<AuthBloc>();
              return MyApp(router: createRouter(authBloc));
            },
          ),
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final GoRouter router;
  const MyApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      title: 'Alerts',
      theme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
