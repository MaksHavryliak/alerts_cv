import 'package:alerts_cv/features/alerts/presentation/bloc/alerts_bloc.dart';
import 'package:alerts_cv/features/alerts/presentation/ui/alerts_screen.dart';
import 'package:alerts_cv/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:alerts_cv/features/auth/presentation/ui/login_screen.dart';
import 'package:alerts_cv/features/auth/presentation/ui/register_screen.dart';
import 'package:alerts_cv/features/auth/presentation/ui/reset_password.dart';
import 'package:alerts_cv/features/auth/presentation/ui/welcom_screen.dart';
import 'package:alerts_cv/features/home/presentation/ui/home_screen.dart';
import 'package:alerts_cv/features/map/presentation/cubit/map_cubit.dart';
import 'package:alerts_cv/features/map/presentation/ui/deep_state_map_page.dart';
import 'package:alerts_cv/features/news/presentation/cubit/news_cubit.dart';
import 'package:alerts_cv/features/news/presentation/ui/news_screen.dart';
import 'package:alerts_cv/features/news/presentation/ui/web_view_article.dart';
import 'package:alerts_cv/features/settings/ui/language_screen.dart';
import 'package:alerts_cv/features/settings/ui/settings_screen.dart';
import 'package:alerts_cv/features/app/app_navigation.dart';
import 'package:alerts_cv/core/di/injection.dart' as di;
import 'package:alerts_cv/features/user/presentation/ui/change_password.dart';
import 'package:alerts_cv/features/user/presentation/ui/deleted_account.dart';
import 'package:alerts_cv/features/user/presentation/ui/user_screen.dart';
import 'package:alerts_cv/router/page_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AuthBlocListenable extends ChangeNotifier {
  AuthBlocListenable(AuthBloc authBloc) {
    authBloc.stream.listen((_) => notifyListeners());
  }
}

GoRouter createRouter(AuthBloc authBloc) => GoRouter(
  initialLocation: '/welcome',
  refreshListenable: AuthBlocListenable(authBloc),
  redirect: (context, state) {
    final isAuthenticated = authBloc.state is AuthAuthenticated;
    final isOnAuthPage = state.matchedLocation.startsWith('/welcome');

    if (!isAuthenticated && !isOnAuthPage) return '/welcome';
    if (isAuthenticated && isOnAuthPage) return '/home';
    return null;
  },
  routes: [
    GoRoute(
      path: '/welcome',
      name: ScreenNames.welcome,
      builder: (context, state) => const WelcomeScreen(),
      routes: [
        GoRoute(
          path: '/login',
          name: ScreenNames.login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          name: ScreenNames.register,
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/reset-password',
          name: ScreenNames.resetPassword,
          builder: (context, state) => const ResetPasswordScreen(),
        ),
      ],
    ),

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppNavigation(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: ScreenNames.home,
              builder: (context, state) => HomeScreen(),
              routes: [
                GoRoute(
                  path: '/alerts',
                  name: ScreenNames.alerts,
                  pageBuilder: (context, state) => CustomTransitionPage(
                    key: state.pageKey,
                    child: BlocProvider(
                      create: (context) =>
                          di.sl<AlertsBloc>()..add(LoadAlertsEvent()),
                      child: const AlertsScreen(),
                    ),
                    transitionDuration: const Duration(milliseconds: 350),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return ScaleTransition(
                            scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                            ),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                  ),
                ),
                GoRoute(
                  path: '/map',
                  name: ScreenNames.map,
                  pageBuilder: (context, state) => CustomTransitionPage(
                    key: state.pageKey,
                    child: BlocProvider(
                      create: (context) => di.sl<MapCubit>(),
                      child: const MapPage(),
                    ),
                    transitionDuration: const Duration(milliseconds: 350),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return ScaleTransition(
                            scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                            ),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/news',
              name: ScreenNames.news,
              builder: (context, state) => BlocProvider(
                create: (context) => di.sl<NewsCubit>()..getTopNews(),
                child: const NewsScreen(),
              ),
              routes: [
                GoRoute(
                  path: 'article/:url',
                  name: ScreenNames.webViewArticle,
                  pageBuilder: (context, state) => CustomTransitionPage(
                    key: state.pageKey,
                    child: WebViewArticleScreen(
                      url: state.pathParameters['url'] ?? '',
                    ),
                    transitionDuration: const Duration(milliseconds: 350),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return ScaleTransition(
                            scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                            ),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              name: ScreenNames.settings,
              builder: (context, state) => const SettingsScreen(),
              routes: [
                GoRoute(
                  path: 'language',
                  name: ScreenNames.language,
                  builder: (context, state) => LanguageScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/user',
              name: ScreenNames.user,
              builder: (context, state) => const UserScreen(),
              routes: [
                GoRoute(
                  path: 'password',
                  name: ScreenNames.password,
                  pageBuilder: (context, state) => CustomTransitionPage(
                    key: state.pageKey,
                    child: const ChangePasswordScreen(),
                    transitionDuration: const Duration(milliseconds: 200),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return ScaleTransition(
                            scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                            ),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                  ),
                ),
                GoRoute(
                  path: 'deleted-account',
                  name: ScreenNames.deletedAccount,
                  pageBuilder: (context, state) => CustomTransitionPage(
                    key: state.pageKey,
                    child: const DeleteAccountScreen(),
                    transitionDuration: const Duration(milliseconds: 200),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return ScaleTransition(
                            scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                            ),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
