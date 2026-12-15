// Flutter imports:
import 'package:flutter/widgets.dart';

// Runs a callback at startup and whenever the app returns to the foreground
class LifecycleRefresher extends StatefulWidget {
  const LifecycleRefresher({super.key, required this.onRefresh, required this.child});

  final VoidCallback onRefresh;
  final Widget child;

  @override
  State<LifecycleRefresher> createState() => _LifecycleRefresherState();
}

class _LifecycleRefresherState extends State<LifecycleRefresher> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.onRefresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) widget.onRefresh();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
