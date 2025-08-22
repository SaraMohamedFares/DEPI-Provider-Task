import 'package:depi/productsDetails.dart';
import 'package:flutter/widgets.dart';

class CartModel extends ChangeNotifier{

  List<Products> products=[];

  void add (Products product){
    products.add(product);
    notifyListeners();
  }

  void remove (Products product){
    products.remove(product);
    notifyListeners();
  }

  void clear (){
    products.clear();
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var product in products) {
      total += product.price;
    }
    return total;
  }


}
