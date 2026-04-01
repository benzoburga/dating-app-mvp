import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BouncyConnectButton extends StatefulWidget {
  final double size;
  final String label;
  final VoidCallback onTap;
  final bool enabled;

  const BouncyConnectButton({
    super.key,
    required this.onTap,
    this.size = 140,
    this.label = 'Conectar',
    this.enabled = true,
  });

  @override
  State<BouncyConnectButton> createState() => _BouncyConnectButtonState();
}

class _BouncyConnectButtonState extends State<BouncyConnectButton>
    with TickerProviderStateMixin {
  late final AnimationController _idleCtrl;   // “respira”/rebota suave
  late final AnimationController _pressCtrl;  // compresión al tocar
  late final Animation<double> _idleScale;
  late final Animation<double> _pressScale;

  @override
  void initState() {
    super.initState();

    _idleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.0,
      upperBound: 1.0,
    );

    _idleScale = Tween(begin: 0.98, end: 1.04).animate(
      CurvedAnimation(parent: _idleCtrl, curve: Curves.easeInOut),
    );

    _pressScale = Tween(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _pressCtrl, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _idleCtrl.dispose();
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;

    return AnimatedBuilder(
      animation: Listenable.merge([_idleCtrl, _pressCtrl]),
      builder: (context, _) {
        final scale = _idleScale.value * _pressScale.value;

        return Transform.scale(
          scale: scale,
          child: GestureDetector(
            onTapDown: widget.enabled ? (_) => _pressCtrl.forward() : null,
            onTapCancel: widget.enabled ? () => _pressCtrl.reverse() : null,
            onTapUp: widget.enabled
                ? (_) async {
              await _pressCtrl.reverse();
              HapticFeedback.lightImpact();
              widget.onTap();
            }
                : null,
            child: Opacity(
              opacity: widget.enabled ? 1 : 0.6,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFF5F9A), Color(0xFFFF2F6D)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF2F6D).withOpacity(0.45),
                      blurRadius: 28,
                      spreadRadius: 2,
                    ),
                    const BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: size * 0.94,
                      height: size * 0.94,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.35),
                          width: 3,
                        ),
                      ),
                    ),
                    Text(
                      widget.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 20,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
