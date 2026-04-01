import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _Stub(title: 'Home');
  }
}

class _Stub extends StatelessWidget {
  final String title;
  const _Stub({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Text(title,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
      ),
    );
  }
}
