import 'package:depi/cartModel.dart';
import 'package:depi/productsDetails.dart';
import 'package:flutter/widgets.dart';

class WishlistModel extends ChangeNotifier{

  List<Products> products=[];
  CartModel cart= CartModel();

  void add (Products product){
    products.add(product);
    notifyListeners();
  }

  void remove (Products product){
    products.remove(product);
    notifyListeners();
  }

  void addCart(Products product){
    cart.products.add(product);
    notifyListeners();
  }

  bool isInWishlist(Products product) {
    return products.contains(product);
  }


}
