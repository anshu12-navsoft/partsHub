import 'package:flutter/material.dart';
class CustomOutlinedButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Widget icon;
  final bool isLoading;
  final double height;

  const CustomOutlinedButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.icon,
    this.isLoading = false,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: OutlinedButton.icon(
        icon: icon,
        label: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(),
              )
            : Text(title),
        onPressed: isLoading ? null : onTap,
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}