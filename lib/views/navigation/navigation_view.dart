import 'package:bibibubu/views/home/home_view.dart';
import 'package:bibibubu/views/time_click/time_view.dart';
import 'package:flutter/material.dart';
import 'dart:math'; // Used for min function

// ✨ OPTIMIZATION: The model now accepts a WidgetBuilder instead of a Widget.
class NavigationDestinationModel {
  final IconData icon;
  final String label;
  final Widget Function()
  pageBuilder; // Changed from Widget to a builder function

  const NavigationDestinationModel({
    required this.icon,
    required this.label,
    required this.pageBuilder,
  });
}

class NavigationView extends StatefulWidget {
  const NavigationView({super.key, required this.title});
  final String title;

  @override
  State<NavigationView> createState() => _NavigationViewState();
}

class _NavigationViewState extends State<NavigationView> {
  int _selectedIndex = 0;
  bool _isRailExtended = false;

  // ✨ OPTIMIZATION: The list is now static and const, as it's configuration data.
  // It uses widget builders '() => Page()' for lazy instantiation.
  static const List<NavigationDestinationModel> _allDestinations = [
    NavigationDestinationModel(
      icon: Icons.home,
      label: 'Home',
      pageBuilder: HomeView.new, // Use .new for a tear-off
    ),
    NavigationDestinationModel(
      icon: Icons.timer,
      label: 'Timer',
      pageBuilder: TimerPage.new,
    ),
    // Add more destinations here if needed
  ];

  // ✨ REFACTOR: Define max count as a class-level constant.
  static const int _maxPrimaryNavCount = 4;

  @override
  Widget build(BuildContext context) {
    // This IndexedStack holds your pages and preserves their state.
    // We must keep it in the widget tree at all times.
    final Widget mainArea = IndexedStack(
      index: _selectedIndex,
      children: _allDestinations.map((dest) => dest.pageBuilder()).toList(),
    );

    return Scaffold(
      // The body is ALWAYS a Row. This consistency is the key to preserving state.
      body: Row(
        children: [
          // Conditionally show the NavigationRail for wide screens.
          // Use MediaQuery to get the screen's width.
          if (MediaQuery.of(context).size.width >= 600)
            _buildWideNavigationRail(), // Just the rail
          // Conditionally show the divider for wide screens.
          if (MediaQuery.of(context).size.width >= 600)
            const VerticalDivider(thickness: 1, width: 1),

          // The main content area is ALWAYS here, expanded to fill the space.
          // Its position in the tree never changes.
          Expanded(child: mainArea),
        ],
      ),
      // The Scaffold's bottomNavigationBar property is conditionally populated.
      // This doesn't affect the body, so the state is safe.
      bottomNavigationBar: MediaQuery.of(context).size.width < 600
          ? _buildNarrowBottomBar() // Just the bottom bar
          : null, // On wide screens, there is no bottom navigation bar.
    );
  }

  Widget _buildNarrowBottomBar() {
    final int primaryNavCount = min(
      _allDestinations.length,
      _maxPrimaryNavCount,
    );
    final int bottomNavIndex = _selectedIndex < primaryNavCount
        ? _selectedIndex
        : primaryNavCount;

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: [
        ..._allDestinations.sublist(0, primaryNavCount).map((dest) {
          return BottomNavigationBarItem(
            icon: Icon(dest.icon),
            label: dest.label,
          );
        }),
        if (_allDestinations.length > primaryNavCount)
          const BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'More',
          ),
      ],
      currentIndex: bottomNavIndex,
      onTap: (value) {
        if (value < primaryNavCount) {
          setState(() => _selectedIndex = value);
        } else {
          _showMoreOptions(context);
        }
      },
    );
  }

  // ✨ REFACTOR: Create a method that just builds the NavigationRail.
  Widget _buildWideNavigationRail() {
    // This is the logic extracted from your old _buildWideLayout method.
    return Stack(
      children: [
        NavigationRail(
          extended: _isRailExtended,
          minExtendedWidth: 165.0,
          leading: const SizedBox(height: 40),
          destinations: _allDestinations.map((dest) {
            return NavigationRailDestination(
              icon: Tooltip(message: dest.label, child: Icon(dest.icon)),
              label: Text(dest.label),
            );
          }).toList(),
          selectedIndex: _selectedIndex,
          onDestinationSelected: (value) =>
              setState(() => _selectedIndex = value),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 10.0, left: 20),
            child: IconButton(
              icon: Icon(_isRailExtended ? Icons.menu_open : Icons.menu),
              onPressed: () =>
                  setState(() => _isRailExtended = !_isRailExtended),
            ),
          ),
        ),
      ],
    );
  }

  // ✨ REFACTOR: New method for the narrow layout (BottomNavigationBar).
  Widget _buildNarrowLayout(BuildContext context, Widget mainArea) {
    final int primaryNavCount = min(
      _allDestinations.length,
      _maxPrimaryNavCount,
    );
    final int bottomNavIndex = _selectedIndex < primaryNavCount
        ? _selectedIndex
        : primaryNavCount;

    return Column(
      children: [
        Expanded(child: mainArea),
        BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: [
            ..._allDestinations.sublist(0, primaryNavCount).map((dest) {
              return BottomNavigationBarItem(
                icon: Icon(dest.icon),
                label: dest.label,
              );
            }),
            if (_allDestinations.length > primaryNavCount)
              const BottomNavigationBarItem(
                icon: Icon(Icons.more_horiz),
                label: 'More',
              ),
          ],
          currentIndex: bottomNavIndex,
          onTap: (value) {
            if (value < primaryNavCount) {
              setState(() => _selectedIndex = value);
            } else {
              _showMoreOptions(context);
            }
          },
        ),
      ],
    );
  }

  // ✨ REFACTOR: New method for the wide layout (NavigationRail).
  Widget _buildWideLayout(BuildContext context, Widget mainArea) {
    return Row(
      children: [
        //  MODIFIED SECTION: Wrap the NavigationRail in a Stack
        Stack(
          children: [
            NavigationRail(
              extended: _isRailExtended,
              minExtendedWidth: 165.0,
              // 1. Use a SizedBox as a placeholder to maintain vertical spacing.
              leading: const SizedBox(height: 40),
              destinations: _allDestinations.map((dest) {
                return NavigationRailDestination(
                  icon: Tooltip(message: dest.label, child: Icon(dest.icon)),
                  label: Text(dest.label),
                );
              }).toList(),
              selectedIndex: _selectedIndex,
              onDestinationSelected: (value) =>
                  setState(() => _selectedIndex = value),
            ),
            // 2. Add the real IconButton here, aligned to the top-center of the Stack.
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 10.0,
                  left: 20,
                ), // Adjust top padding as needed
                child: IconButton(
                  icon: Icon(_isRailExtended ? Icons.menu_open : Icons.menu),
                  onPressed: () =>
                      setState(() => _isRailExtended = !_isRailExtended),
                ),
              ),
            ),
          ],
        ),
        // END MODIFIED SECTION
        const VerticalDivider(thickness: 1, width: 1),
        Expanded(child: mainArea),
      ],
    );
  }

  // This function remains largely the same but uses the constants.
  void _showMoreOptions(BuildContext context) {
    final int primaryNavCount = min(
      _allDestinations.length,
      _maxPrimaryNavCount,
    );
    final overflowDestinations = _allDestinations.sublist(primaryNavCount);

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: overflowDestinations.length,
          itemBuilder: (context, index) {
            final dest = overflowDestinations[index];
            return ListTile(
              leading: Icon(dest.icon),
              title: Text(dest.label),
              onTap: () {
                Navigator.pop(context);
                setState(() => _selectedIndex = primaryNavCount + index);
              },
            );
          },
        );
      },
    );
  }
}
