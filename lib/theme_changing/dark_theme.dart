import 'package:flutter/material.dart';
import 'package:multiple_provider/theme_changing/theme_changer_provider.dart';
import 'package:provider/provider.dart';

class DarkTheme extends StatefulWidget {
  const DarkTheme({super.key});

  @override
  State<DarkTheme> createState() => _DarkThemeState();
}

class _DarkThemeState extends State<DarkTheme> {
  @override
  Widget build(BuildContext context) {
    final themeChangerProvider = Provider.of<ThemeChangerProvider>(context) ;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Subscribe'),
      ),
      body: Column(
        children: [
              RadioListTile(
                  title: const Text('Light Mode'),
                  value: ThemeMode.light,
                  groupValue: themeChangerProvider.themeMode ,
                  onChanged:themeChangerProvider.setTheme
              ) ,
          RadioListTile(
            title: const Text('Dark Mode'),
              value: ThemeMode.dark,
              groupValue: themeChangerProvider.themeMode ,
              onChanged:themeChangerProvider.setTheme
          ) ,
          RadioListTile(
            title: const Text('System Mode'),
              value: ThemeMode.system,
              groupValue: themeChangerProvider.themeMode ,
              onChanged:themeChangerProvider.setTheme
          ) ,
        ],
      ),

    ) ;
  }
}
