import 'package:finepay/constante.dart';
import 'package:flutter/material.dart';

class NavItem extends StatefulWidget {
  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.active,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final void Function()? onTap;

  @override
  State<NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<NavItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            widget.icon, 
            color: widget.active ?AppColors.primaryBrown : AppColors.textSecondary
          ),
          Text(
            widget.label,
              style: TextStyle(
                fontSize: 12,
                color: widget.active ?AppColors.primaryBrown : AppColors.textSecondary
              ),
          )
        ],
      ),
    );
  }
}
