import 'package:material_ui/material_ui.dart';

import 'about_ui.dart';
import 'bmi_ui.dart';
import 'bmr_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});
  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int selectedIndex = 1;
  void _select(int index) => setState(() => selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.monitor_heart_outlined,
                  size: 21, color: Colors.white)),
          const SizedBox(width: 10),
          const Flexible(
              child: Text('Body Health Calculator',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18))),
        ]),
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Divider(height: 1, color: theme.dividerColor)),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border(top: BorderSide(color: theme.dividerColor))),
        child: SafeArea(
            top: false,
            child: Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 540),
                  child: NavigationBar(
                      height: 68,
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      indicatorColor: theme.colorScheme.primaryContainer,
                      selectedIndex: selectedIndex,
                      onDestinationSelected: _select,
                      destinations: const [
                        NavigationDestination(
                            icon: Icon(Icons.monitor_weight_outlined),
                            selectedIcon: Icon(Icons.monitor_weight),
                            label: 'BMI'),
                        NavigationDestination(
                            icon: Icon(Icons.home_outlined),
                            selectedIcon: Icon(Icons.home_rounded),
                            label: 'About'),
                        NavigationDestination(
                            icon: Icon(Icons.favorite_outline_rounded),
                            selectedIcon: Icon(Icons.favorite_rounded),
                            label: 'BMR'),
                      ]),
                ))),
      ),
      body: [
        const BmiUi(),
        AboutUi(onBmi: () => _select(0), onBmr: () => _select(2)),
        const BmrUi(),
      ][selectedIndex],
    );
  }
}
