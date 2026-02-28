import 'package:alerts_cv/core/theme/app_colors.dart';
import 'package:alerts_cv/features/alerts/presentation/bloc/alerts_bloc.dart';
import 'package:alerts_cv/features/alerts/presentation/widgets/alert_card.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text(
          LocaleKeys.alerts_status_of_regions.tr(),
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        actions: [
          IconButton(
            color: Colors.white,
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<AlertsBloc>().add(LoadAlertsEvent()),
          ),
        ],
      ),
      body: BlocBuilder<AlertsBloc, AlertsState>(
        builder: (context, state) {
          if (state is AlertsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AlertsError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (state is AlertsLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<AlertsBloc>().add(LoadAlertsEvent());
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.alerts.length,
                itemBuilder: (context, index) {
                  return AlertCard(alert: state.alerts[index]);
                },
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
