
import 'package:flutter/material.dart';
import '../../styles/design_system.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  const PrimaryButton({Key? key, required this.label, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: DesignSystem.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignSystem.rMd)),
        padding: const EdgeInsets.symmetric(vertical: DesignSystem.lg, horizontal: DesignSystem.xl),
      ),
      child: Text(label, style: DesignSystem.label.copyWith(color: Colors.white)),
    );
  }
}
