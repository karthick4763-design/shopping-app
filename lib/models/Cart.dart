import 'package:flutter/material.dart';
import 'package:unknown/models/Tshirts.dart';

class Cart extends ChangeNotifier{
  List<Tshirts> shirtCart=
  [
    Tshirts(name:"Urban Sketch Tee", price: "799", imagepath: "lib/images/img1.jpg", desc: "An artistic city sketch print"),
    Tshirts(name: "City Centre Tee", price: "749", imagepath: "lib/images/img2.jpg", desc: "city skyline modern urban"),
    Tshirts(name: "Flying Birds Tee", price: "800", imagepath: "lib/images/img3.jpg", desc:"Elegant bird artwork printed"),
    Tshirts(name: "Collen Itinerary Tee", price: "400", imagepath: "lib/images/img4.jpg", desc: "Travel-inspired street sketch "),
    Tshirts(name: "Misty Forest Tee", price: "500", imagepath: "lib/images/img5.jpg", desc: "Beautiful forest silhouette ")
  ];
  List<Tshirts>userCart=[];
  List<Tshirts> getShirtCart(){
    return shirtCart;
  }
  List<Tshirts> getUserCart(){
    return userCart;
  }
  void addShirt(Tshirts shirt){
    int index=userCart.indexWhere((item)=>item.name==shirt.name);
    if(index==-1){
    userCart.add(shirt);}
    else{
      userCart[index].quantity=userCart[index].quantity+1;
    }
    notifyListeners();
  }
  void deleteShirt(Tshirts shirt){
    userCart.remove(shirt);
    notifyListeners();
  }
  void increaseQuantity(Tshirts shirt){
    int index=userCart.indexWhere((item)=>item.name==shirt.name);
    userCart[index].quantity++;
    notifyListeners();
  }
  void decreaseQuantity(Tshirts shirt) {
  int index = userCart.indexWhere((item) => item.name == shirt.name,);
  if (userCart[index].quantity > 1) {
    userCart[index].quantity--;
  } else {
    userCart.remove(shirt);
  }
  notifyListeners();
}
String getTotalPrice(){
  double total=0;
  for (Tshirts s in userCart) {
    total += (double.parse(s.price) * s.quantity);
  }
  return total.toString();
}
void clearCart() {
  userCart.clear();
  notifyListeners();
}
}