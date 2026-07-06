import 'package:flutter/material.dart';
import 'package:ui_app/sample_data/products.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  double getTotalAmount(){
    double total=0;
    for(var item in CartList){
      total+=item.product.price*
    item.quantity;
    }
    return total;
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text("MY CART"),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black12,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    "Total",style: TextStyle(fontSize: 18),
                  ),
                  Spacer(),
                  Text(
                    "\$${getTotalAmount().toStringAsFixed(2)}",
                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),
                  ),
                ],
              ),
              SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding:
                      EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: (){},
                  child: Text(
                    "PAY NOW",
                    style: TextStyle(color: Colors.white),
                  ),

                ),
              ),
            ],
        ),
      ),
      body: CartList.isEmpty?
      Center(
        child: Text("Cart is empty",
        style: TextStyle(fontSize: 20,
        ),
        ),

      )
:ListView.builder(
        itemCount: CartList.length,
        itemBuilder: (context,index){
          final item = CartList[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: Padding(padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      item.product.image,
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.product.name,
                            style: TextStyle(fontWeight:
                            FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text("\$${item.product.price}",
                          ),
                        ],
                      ),
                  ),
                  Row(
                    children: [
                      IconButton(
                          onPressed:(){
                            setState(() {
                              item.quantity--;
                              if(item.quantity<=0){
                                CartList.removeAt(index);
                              }
                            });
                          },
                      icon:
                        Icon(Icons.remove_circle),
                      ),
                      Text(
                        item.quantity.toString(),
                        style: TextStyle(fontSize: 18,
                        ),
                      ),
                      IconButton(
                          onPressed:(){
                            setState(() {
                              item.quantity++;
                            });
                          },
                        icon:
                        Icon(Icons.add_circle),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      )
    );
  }
}
