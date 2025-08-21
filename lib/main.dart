import 'package:flutter/material.dart';
import 'package:multiple_provider/provider/example_provider.dart';
import 'package:multiple_provider/favourite/favourite_provider.dart';
import 'package:multiple_provider/provider/provider.dart';
import 'package:multiple_provider/statelesstostatefulconversion/conversion.dart';
import 'package:multiple_provider/theme_changing/theme_changer_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   // final themeChanger = Provider.of<ThemeChangerProvider>(context) ;

    return MultiProvider(
      providers : [
        ChangeNotifierProvider(create: (_) => ThemeChangerProvider()) ,
        ChangeNotifierProvider(create: (_) => FavouriteProvider()) ,
        ChangeNotifierProvider(create: (_) => ExampleProvider()) ,
        ChangeNotifierProvider(create: (_) => MultipleProviderClass()),
      ] ,

          child : Builder(builder: (BuildContext context){
            final themeChanger = Provider.of<ThemeChangerProvider>(context) ;
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Flutter Demo',
              themeMode: themeChanger.themeMode,
              theme: ThemeData(
                primarySwatch: Colors.blue,
                useMaterial3: false,
              ),
              darkTheme: ThemeData(
                brightness: Brightness.dark ,
              ),

              home:  const ConversionScreen() ,
            ) ;
          }) ,


    ) ;


  }
}


