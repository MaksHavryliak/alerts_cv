import 'package:alerts_cv/core/widgets/widgets.dart';
import 'package:alerts_cv/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:alerts_cv/router/page_names.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  @override
  Widget build(BuildContext context) {
    logaut() {
      context.read<AuthBloc>().add(AuthSignedOut());
    }

    return Scaffold(
      body: Center(
        child: ListView(
          padding: EdgeInsets.all(10),
          children: [
            SizedBox(height: 70),
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: Text(
                'My profil',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
            ),
            SizedBox(height: 10),
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: Container(height: 5, width: 40, color: Colors.amber),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                height: 150,
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1C1C1C), Color(0xFF2E2E2E)],
                  ),
                  border: Border.all(color: Color(0xFFAAAAAA), width: 2.5),
                ),
                child: Center(
                  child: Column(
                    children: [
                      SizedBox(height: 15),
                      Icon(
                        Icons.warning_rounded,
                        color: const Color.fromARGB(255, 187, 188, 120),
                        size: 46,
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Alerts',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 2),
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          if (state is AuthAuthenticated) {
                            return Text(state.email);
                          }
                          return SizedBox();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            FeatureCard(
              title: 'Change Password',
              onTap: () => context.goNamed(ScreenNames.password),
            ),
            SizedBox(height: 5),
            FeatureCard(
              title: 'Deleted Account',
              onTap: () => context.goNamed(ScreenNames.deletedAccount),
            ),
            SizedBox(height: 5),
            FeatureCard(
              title: LocaleKeys.settings_logout.tr(),
              onTap: logaut,
              textColor: Colors.red,
              icon: Icons.logout,
              iconColor: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}
