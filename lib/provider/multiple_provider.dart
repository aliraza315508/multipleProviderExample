import 'package:flutter/material.dart';
import 'package:multiple_provider/provider/provider.dart';
import 'package:provider/provider.dart';

class MultipleProvider extends StatefulWidget {
  const MultipleProvider({super.key});

  @override
  State<MultipleProvider> createState() => _MultipleProviderState();
}

class _MultipleProviderState extends State<MultipleProvider> {
  @override
  Widget build(BuildContext context) {

    print("build") ;
    return Scaffold(appBar:
      AppBar(
        centerTitle: true,
        title: const Text(
          "Subscribe" , style: TextStyle(
          fontSize: 25 , fontWeight: FontWeight.bold
        ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer<MultipleProviderClass>
            (builder: (context , value , child){
return   Slider(
    min: 0,
    max: 1,
    value: value.value,
    onChanged: (val){
      value.setValue(val) ;
    }
) ;
          }) ,

          Consumer<MultipleProviderClass>(builder: (context , value , child){
            return Row(
              children: [Expanded
                (child: Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(value.value) ,
                ),
                child: const Center(
                  child: Text("COntainer 1"),
                ) ,
              ) ,
              ) ,
                Expanded
                  (child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                      color: Colors.red.withOpacity(value.value)
                  ),
                  child: const Center(
                    child: Text("COntainer 2"),
                  ) ,
                ) ,
                ) ,
              ],
            ) ;
          }) ,


        ],
      ),
    ) ;
  }
}
