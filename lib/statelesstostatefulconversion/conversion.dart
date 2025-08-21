import 'package:flutter/material.dart';

class ConversionScreen extends StatelessWidget {
   const ConversionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> counter = ValueNotifier<int>(0) ;
    ValueNotifier<bool> toggle = ValueNotifier<bool>(false) ;

    print('build') ;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Subscribe" ,
        ),
      ),
      body: Column(
        children: [
          ValueListenableBuilder(valueListenable: toggle,
              builder: (context , value , child){
            return TextFormField(
              obscureText: toggle.value,
              decoration: InputDecoration(
                hintText: "Password" ,
                suffix: InkWell(
                  onTap: (){
                    toggle.value = !toggle.value ;
                  },
                  child: Icon(toggle.value? Icons.visibility_off_outlined :
                  Icons.visibility
                  ),
                ) ,
              ),
            ) ;
              }) ,


          Center(
              child: ValueListenableBuilder(
                valueListenable: counter,
                builder: (context , value , child){
                  return Text(
                    counter.value.toString() , style: const TextStyle(fontSize:50),
                  ) ;
                },
              )
          ),
        ],
      ) ,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter.value++ ;
          print(counter.value.toString()) ;
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
