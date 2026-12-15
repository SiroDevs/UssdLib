// Flutter imports:
import 'package:flutter/widgets.dart';

// Detects two-finger pinches without competing with scrolling gestures
class PinchZoomDetector extends StatefulWidget {
  const PinchZoomDetector({
    super.key,
    required this.child,
    required this.scale,
    required this.onScaleChanged,
    required this.onScaleEnd,
  });

  final Widget child;
  final double scale;
  final ValueChanged<double> onScaleChanged;
  final VoidCallback onScaleEnd;

  @override
  State<PinchZoomDetector> createState() => _PinchZoomDetectorState();
}

class _PinchZoomDetectorState extends State<PinchZoomDetector> {
  final Map<int, Offset> _pointers = {};
  double? _startDistance;
  double _startScale = 1;

  double _distance() {
    final points = _pointers.values.toList();
    return (points[0] - points[1]).distance;
  }

  void _onDown(PointerDownEvent event) {
    _pointers[event.pointer] = event.position;
    if (_pointers.length == 2) {
      _startDistance = _distance();
      _startScale = widget.scale;
    }
  }

  void _onMove(PointerMoveEvent event) {
    if (!_pointers.containsKey(event.pointer)) return;
    _pointers[event.pointer] = event.position;
    final start = _startDistance;
    if (_pointers.length == 2 && start != null && start > 0) {
      widget.onScaleChanged(_startScale * _distance() / start);
    }
  }

  void _onRelease(PointerEvent event) {
    if (_pointers.length == 2 && _startDistance != null) widget.onScaleEnd();
    _pointers.remove(event.pointer);
    _startDistance = null;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: _onDown,
      onPointerMove: _onMove,
      onPointerUp: _onRelease,
      onPointerCancel: _onRelease,
      child: widget.child,
    );
  }
}
