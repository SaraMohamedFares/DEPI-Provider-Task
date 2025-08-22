import 'package:depi/cartModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,title: Text('Cart'),),
      body: Consumer<CartModel>(
        builder: (context,cart,_) {

          return  cart.products.isEmpty
          ? Center(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined,color: Colors.grey,size: 80,),
              SizedBox(height: 10,),
              Text("Your Cart Is Empty",style: TextStyle(fontSize: 20,color: Colors.grey,),),
            ],
          )
          )
              : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                    itemCount: cart.products.length,
                    itemBuilder: (context,index)=>Padding(

                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(cart.products[index].name,style: TextStyle(fontSize: 20),),

                          IconButton(onPressed: (){
                            cart.remove(cart.products[index]);
                          }, icon: Icon(Icons.remove)),

                        ],
                      ),
                    )
                    ),
                  ),
                  Text(
                    "Total: \$${cart.totalPrice.toStringAsFixed(2)}",
                    style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20,),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(onPressed: (){
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Order PLaced Successfully!')));
                      cart.clear();
                    }, child: Text("Checkout",style: TextStyle(fontSize: 20),)),
                  ),
                 const SizedBox(height: 20,),
                ],
              );
        }
      ),
    );
  }
}
