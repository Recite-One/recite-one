import 'package:flutter/material.dart';

class CustomMultiRadio extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const CustomMultiRadio({
    super.key,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 24,
        width: 24,
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey,
            width: 1,
          ),
        ),
        child: isSelected
            ? Center(
          child: Icon(
            Icons.check,
            size: 16,
            color: Colors.white,
          ),
        )
            : SizedBox.shrink(),
      ),
    );
  }
}
