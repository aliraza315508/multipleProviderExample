import 'package:flutter/material.dart';
import 'package:multiple_provider/favourite/favourite_provider.dart';
import 'package:multiple_provider/favourite/myfavourite.dart';
import 'package:provider/provider.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  List<int>  favoriteList = [] ;
  @override
  Widget build(BuildContext context) {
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
                itemCount: 10000,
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
