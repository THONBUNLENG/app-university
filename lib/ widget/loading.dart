import 'package:flutter/material.dart';

class LoadingService {
  static OverlayEntry? _overlay;

  static void show(BuildContext context, {String message = "Processing..."}) {
    if (_overlay != null) return;
    _overlay = OverlayEntry(
      builder: (context) => _PremiumLoadingWidget(message: message),
    );
    Overlay.of(context).insert(_overlay!);
  }

  static Future<void> showSuccess(
    BuildContext context, {
    String message = "Success!",
  }) async {
    hide();
    _overlay = OverlayEntry(
      builder: (context) => _SuccessWidget(message: message),
    );
    Overlay.of(context).insert(_overlay!);

    await Future.delayed(const Duration(seconds: 2));
    hide();
  }

  static void hide() {
    _overlay?.remove();
    _overlay = null;
  }
}

class _PremiumLoadingWidget extends StatefulWidget {
  final String message;

  const _PremiumLoadingWidget({required this.message});

  @override
  State<_PremiumLoadingWidget> createState() => _PremiumLoadingWidgetState();
}

class _PremiumLoadingWidgetState extends State<_PremiumLoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.8),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RotationTransition(
              turns: _controller,
              child: Container(
                width: 85,
                height: 85,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Image.asset("assets/image/logo_profile.png"),
                ),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              widget.message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuccessWidget extends StatelessWidget {
  final String message;

  const _SuccessWidget({required this.message});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.8),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: Colors.greenAccent,
              size: 90,
            ),
            const SizedBox(height: 20),
            Text(
              message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
