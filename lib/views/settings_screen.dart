import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SwitchListTile(
          title: Text(
            'Dark mode',
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
          ),
          value: provider.isDark,
          onChanged: (_) => provider.toggleTheme(),
          activeThumbColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
