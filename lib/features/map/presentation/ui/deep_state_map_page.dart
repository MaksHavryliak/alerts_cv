import 'package:alerts_cv/core/theme/app_colors.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../cubit/map_cubit.dart';
import '../cubit/map_state.dart';

class DeepStateMapPage extends StatelessWidget {
  const DeepStateMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DeepStateMapView();
  }
}

class _DeepStateMapView extends StatefulWidget {
  const _DeepStateMapView();

  @override
  State<_DeepStateMapView> createState() => _DeepStateMapViewState();
}

class _DeepStateMapViewState extends State<_DeepStateMapView> {
  late final WebViewController _controller;
  bool _controllerInitialized = false;

  void _initController(String url, MapCubit cubit) {
    if (_controllerInitialized) return;
    _controllerInitialized = true;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(
        'Mozilla/5.0 (Linux; Android 10; Mobile) '
        'AppleWebKit/537.36 (KHTML, like Gecko) '
        'Chrome/120.0.0.0 Mobile Safari/537.36',
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => cubit.onPageStarted(),
          onPageFinished: (_) => cubit.onPageFinished(),
          onWebResourceError: (error) => cubit.onPageError(error.description),
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MapCubit, MapState>(
      listener: (context, state) {
        if (state is MapError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(LocaleKeys.map_error.tr(args: [state.message])),
            ),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<MapCubit>();

        if (state is MapLoading || state is MapLoaded) {
          final url = switch (state) {
            MapLoading(:final url) => url,
            MapLoaded(:final url) => url,
            _ => '',
          };
          _initController(url, cubit);
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.surface,
            foregroundColor: AppColors.textPrimary,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 8),
                Text(
                  LocaleKeys.map_title.tr(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.refresh, color: AppColors.textPrimary),
                onPressed: _controllerInitialized
                    ? () => _controller.reload()
                    : null,
              ),
            ],
          ),
          body: Stack(
            children: [
              if (_controllerInitialized)
                WebViewWidget(controller: _controller),

              if (state is MapLoading)
                Container(
                  color: AppColors.scaffold,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          color: Color(0xFF00D4FF),
                          strokeWidth: 2,
                        ),
                        SizedBox(height: 16),
                        Text(
                          LocaleKeys.map_loading.tr(),
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 14,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (state is MapError)
                Container(
                  color: AppColors.scaffold,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: AppColors.warning,
                          size: 48,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          state.message,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => cubit.loadUrl(),
                          child: Text(LocaleKeys.map_error.tr()),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
