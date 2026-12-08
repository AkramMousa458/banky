import 'package:banky/core/language/app_translations.dart';
import 'package:banky/features/base/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:banky/features/home/presentation/screens/home_screen.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:flutter/material.dart';


class BaseScreen extends StatefulWidget {
  const BaseScreen({super.key});
  static const String routeName = '/base-screen';

  static void changeTab(BuildContext context, int index) {
    final state = context.findAncestorStateOfType<_BaseScreenState>();
    if (state != null && state._selectedIndex != index) {
      state._onItemTapped(index);
    }
  }

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const _PlaceholderTabScreen(translationKey: 'services_nav_title'),
    const _PlaceholderTabScreen(translationKey: 'calculator'),
    const _PlaceholderTabScreen(translationKey: 'favorites'),
    const BranchSelectionScreen(showBackButton: false),
    const _PlaceholderTabScreen(translationKey: 'contact'),
  ];

  @override
  void initState() {
    super.initState();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      // if (_selectedIndex == 0) {
      //   locator<ServicesCubit>().fetchServices();
      //   locator<ContactCubit>().fetchContacts();
      // }
    });
  }

  bool get _isOnHomeTab => _selectedIndex == 0;

  void _goToHome() {
    setState(() {
      _selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _isOnHomeTab,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _goToHome();
        }
      },
      // Re-add MultiBlocProvider here once tab cubits are registered.
      child: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: CustomBottomNavBar(
          selectedIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}

class _PlaceholderTabScreen extends StatelessWidget {
  final String translationKey;

  const _PlaceholderTabScreen({required this.translationKey});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(translate(translationKey))),
      body: Center(child: Text(translate(translationKey))),
    );
  }
}
