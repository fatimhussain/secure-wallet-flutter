import 'package:material_ui/material_ui.dart';

/// Main screen after unlocking.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      // TODO(fatimhussain): Show balance card and recent transactions.
      body: const Center(child: Text('Balance and transactions coming soon')),
    );
  }
}
