import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class BachelorMainLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const BachelorMainLayout({
    super.key,
    required this.navigationShell,
  });

  void _goBranch(int index) {
    HapticFeedback.lightImpact(); // Professional touch feedback
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      extendBody: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _goBranch(2), // Center Index
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 8.0,
        shape: const CircleBorder(),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFE57373), // Lighter Red
                Theme.of(context).primaryColor,
              ],
            ),
             boxShadow: [
              BoxShadow(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
                blurRadius: 12,
                spreadRadius: 2,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(Icons.location_on_rounded, color: Colors.white, size: 30),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 12.0,
        elevation: 20.0,
        shadowColor: Colors.black.withValues(alpha: 0.15),
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        height: 72,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Side
            Row(
              children: [
                _buildNavItem(context, Icons.home_rounded, Icons.home_outlined, 0),
                const SizedBox(width: 12),
                _buildNavItem(context, Icons.search_rounded, Icons.search_outlined, 1),
              ],
            ),
            
            // Spacer for FAB (Center)
            const SizedBox(width: 40),

            // Right Side
            Row(
              children: [
                _buildNavItem(context, Icons.favorite_rounded, Icons.favorite_border_rounded, 3),
                const SizedBox(width: 12),
                _buildNavItem(context, Icons.person_rounded, Icons.person_outline_rounded, 4),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData selectedIcon, IconData unselectedIcon, int index) {
    final isSelected = navigationShell.currentIndex == index;
    final primaryColor = Theme.of(context).primaryColor;
    
    return InkWell(
      onTap: () => _goBranch(index),
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12, 
          vertical: 10
        ),
        decoration: BoxDecoration(
          color: isSelected 
             ? primaryColor.withValues(alpha: 0.1) 
             : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : unselectedIcon, 
              color: isSelected ? primaryColor : Colors.grey.shade500, 
              size: 26
            ),
            if (isSelected) 
               Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    _getLabel(index),
                    style: TextStyle(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
               ),
          ],
        ),
      ),
    );
  }

  String _getLabel(int index) {
      switch (index) {
          case 0: return "Home";
          case 1: return "Search";
          case 3: return "Saved";
          case 4: return "Profile";
          default: return "";
      }
  }
}
