import 'package:flutter/material.dart';
import 'package:ticket_bus/features/presentation/pages/reservation_view.dart';
import 'package:ticket_bus/features/presentation/pages/tickets_view.dart';
import 'package:ticket_bus/features/utils/gradient_scaffold.dart';
import 'package:ticket_bus/features/utils/theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [ReservationView(), TicketsView()];

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.primaryPurple,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number),
            label: 'Billets',
          ),
        ],
      ),
    );
  }
}
