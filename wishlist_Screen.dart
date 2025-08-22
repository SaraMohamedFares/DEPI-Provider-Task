import 'package:depi/cartModel.dart';
import 'package:depi/cart_Screen.dart';
import 'package:depi/wishlistModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,title: Text('Wishlist'),
        actions: [ IconButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
            },
            icon: Icon(Icons.shopping_cart)
        ),
        ],),
      body: Consumer<WishlistModel>(
          builder: (context,wish,_) {

            return  wish.products.isEmpty
                ? Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite,color: Colors.grey,size: 80,),
                SizedBox(height: 10,),
                Text("Your Wishlist Is Empty",style: TextStyle(fontSize: 20,color: Colors.grey,),),
              ],
            )
            )
                : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      itemCount: wish.products.length,
                      itemBuilder: (context,index)=>Padding(

                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          child: ListTile(
                            leading: Icon(Icons.favorite,color: Colors.red,),
                            title: Text(wish.products[index].name,),
                            subtitle: Text('\$${wish.products[index].price}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(onPressed: (){
                                  wish.remove(wish.products[index]);
                                }, icon: Icon(Icons.delete_outline)),
                                IconButton(onPressed: (){
                                  Provider.of<CartModel>(context,listen: false).add(wish.products[index]);
                                  wish.remove(wish.products[index]);
                                }, icon: Icon(Icons.add_shopping_cart_outlined)),
                              ],
                            ),
                            
                          ),
                        ),
                      )
                  ),
                ),

              ],
            );
          }
      ),
    );
  }
}
