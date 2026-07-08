import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  final VoidCallback onTap;
  const CustomIconButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 42,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.all(Radius.circular(3)),
      ),
      child: TextButton(
        style: ButtonStyle(alignment: Alignment.center),
        onPressed: onTap,
        child: Container(
          padding: EdgeInsets.all(3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Icon(
            Icons.arrow_forward,
            color: Theme.of(context).iconTheme.color,
          ),
        ),
      ),
    );
  }
}
