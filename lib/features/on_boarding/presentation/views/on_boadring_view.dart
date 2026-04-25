import 'package:flutter/material.dart';
import 'package:furiuts_hub/features/on_boarding/presentation/refactor/on_boadring_view_body.dart';

class OnBoadringView extends StatelessWidget {
  const OnBoadringView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: OnBoadringViewBody()),
    );
  }
}