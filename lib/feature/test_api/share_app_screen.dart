import 'package:flutter/material.dart';

class AutoToggleCircle extends StatefulWidget {
  const AutoToggleCircle({super.key});

  @override
  _AutoToggleCircleState createState() => _AutoToggleCircleState();
}

class _AutoToggleCircleState extends State<AutoToggleCircle> {
  bool _isBig = false;

  void _onButtonClick() async {
    setState(() {
      _isBig = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _isBig = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOutBack,
          width: _isBig ? 200 : 100,
          height: _isBig ? 200 : 100,
          decoration: const BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _onButtonClick,
          child: const Text("Click Me"),
        ),
      ],
    );
  }
}
