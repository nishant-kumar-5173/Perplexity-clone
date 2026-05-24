import 'package:flutter/material.dart';
import 'package:perplexity_clone/theme/colors.dart';
import 'package:perplexity_clone/widgets/side_bar_button.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  bool iscollapsed = true;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(microseconds: 500),
      width: iscollapsed ? 64 : 150,
      color: AppColors.sideNav,
      child: Column(
        children: [
          const SizedBox(height: 16),
          Icon(
            Icons.auto_awesome_mosaic,
            color: AppColors.whiteColor,
            size: iscollapsed ? 30 : 60,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: iscollapsed
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                SideBarButton(
                  iscollapsed: iscollapsed,
                  icon: Icons.add,
                  text: "Home",
                ),
                SideBarButton(
                  iscollapsed: iscollapsed,
                  icon: Icons.search,
                  text: "Search",
                ),
                SideBarButton(
                  iscollapsed: iscollapsed,
                  icon: Icons.language,
                  text: "Spaces",
                ),
                SideBarButton(
                  iscollapsed: iscollapsed,
                  icon: Icons.auto_awesome,
                  text: "Discover",
                ),
                SideBarButton(
                  iscollapsed: iscollapsed,
                  icon: Icons.cloud_outlined,
                  text: "Library",
                ),
                const Spacer(),
                const SizedBox(height: 16),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                iscollapsed = !iscollapsed;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(microseconds: 100),
              margin: EdgeInsets.symmetric(vertical: 14),
              child: Icon(
                iscollapsed
                    ? Icons.keyboard_arrow_right
                    : Icons.keyboard_arrow_left,
                color: AppColors.whiteColor,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
