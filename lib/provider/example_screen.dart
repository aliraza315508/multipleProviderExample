import 'dart:async';
import 'package:flutter/material.dart';
import 'package:multiple_provider/provider/example_provider.dart';
import 'package:provider/provider.dart';


class ProviderScreen extends StatefulWidget {
  const ProviderScreen({super.key});

  @override
  State<ProviderScreen> createState() => _ProviderScreenState();
}

class _ProviderScreenState extends State<ProviderScreen> {

  @override
  void initState(){
    super.initState() ;

    final countProvider = Provider.of<ExampleProvider>
      (context , listen:  false) ;
    Timer.periodic(const Duration(seconds: 2) , (timer){
      countProvider.setCount() ;
    }) ;
  }

  @override
  Widget build(BuildContext context) {
    print(build) ;
    final countProvider = Provider.of<ExampleProvider>
      (context , listen:  false) ;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Subscribe' ,
          style: TextStyle(
            fontSize: 25 ,
            fontWeight: FontWeight.bold ,
          ),
        ),
      ),
      body: Center(
        child: Consumer<ExampleProvider>(builder: (context , value , child){
          print("only this widget build") ;
          return Text(value.count.toString() ,style: const TextStyle(
            fontSize: 50 ,
          ),) ;
        },),
      ) ,

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          countProvider.setCount() ;
        },
        child: const Icon(Icons.add),
      ),
    ) ;
  }
}