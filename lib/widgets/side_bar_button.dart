// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:perplexity_clone/theme/colors.dart';

import 'package:flutter/material.dart';

class SideBarButton extends StatelessWidget {
  final bool iscollapsed;
  final IconData icon;
  final String text;

  const SideBarButton({
    super.key,
    required this.iscollapsed,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: iscollapsed
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          child: Icon(icon, color: AppColors.whiteColor, size: 22),
        ),
        iscollapsed
            ? const SizedBox()
            : Text(
                text,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
      ],
    );
  }
}
