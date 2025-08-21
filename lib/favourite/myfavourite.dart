import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'favourite_provider.dart';

class MyFavourite extends StatefulWidget {
  const MyFavourite({super.key});

  @override
  State<MyFavourite> createState() => _MyFavouriteState();
}

class _MyFavouriteState extends State<MyFavourite> {
  @override
  Widget build(BuildContext context) {

    final favouriteProvider = Provider.of<FavouriteProvider>(context) ;
    return Scaffold(
      appBar: AppBar(
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute
                (builder: (context) => const MyFavourite())) ;
            },
            child: const Icon(Icons.favorite),
          ) ,
          const SizedBox(width: 20,) ,
        ],
        title: const Text(
          "Favourite App" ,
          style: TextStyle(
              fontSize: 20
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                itemCount: favouriteProvider.favouriteList.length,
                itemBuilder: (context , index){
                  return Consumer<FavouriteProvider>
                    (builder: (context ,value , child){
                    return ListTile(
                      onTap: (){
                        if(value.favouriteList.contains(index)){
                          value.removeItem(index) ;
                        }
                        else{
                          value.addItem(index) ;
                        }
                      },
                      title: Text("Item $index"),
                      trailing:
                      value.favouriteList.contains(index) ?
                      const Icon(Icons.favorite) :
                      const Icon(Icons.favorite_border_outlined) ,
                    ) ;
                  }) ;
                }) ,
          ) ,
        ],
      ),
    ) ;

  }
}
