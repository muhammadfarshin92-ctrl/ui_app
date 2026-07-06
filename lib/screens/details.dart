import 'package:flutter/material.dart';
import 'package:ui_app/sample_data/products.dart';

class Details extends StatelessWidget {
  final Product product;

  const Details({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image(
                  image: AssetImage(product.image),
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 25,),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.brand,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(product.name),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber),
                          SizedBox(width: 5),
                          Text(product.rating.toString()),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        spacing: 60,
                        children: [
                          Text(
                            "\$${product.price.toString()}",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          InkWell(
                            onTap: (){
                              int existingIndex = CartList.indexWhere(
                                  (item)=> item.product.name==product.name,
                              );
                              if(existingIndex!=-1){
                                CartList[existingIndex].quantity++;
                              } else{
                                CartList.add(
                                  Cart(product: product),
                                );
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text("Added to cart"),)
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20)
                              ),
                              child: Text("Add to Cart"),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                    ],
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(
                      spacing: 15,
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.deepPurpleAccent,
                          child: Icon(Icons.add, color: Colors.white,),
                        ),
                        Text("03"),
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: Color(0xE4E4E4FF),
                          child: Icon(Icons.remove, color: Colors.black12,),
                        ),
                      ],
                    )),


                ],
              ),
              SizedBox(height: 30,),
              Text("About",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: Colors.blue),),
              SizedBox(height: 8,),
              Text(product.description,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),


            ],

          ),
        ),
      ),
      bottomNavigationBar: Padding(
          padding: const
      EdgeInsets.only(left: 16.0,right: 16.0,bottom: 24.0),
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius:
            BorderRadius.circular(35),

        ),
        padding: const
        EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Buy Now",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),),
            Row(
              children: [
                 Text(
                  "\$${product.price.toString()}",style: TextStyle(color:Colors.white,fontSize: 16,fontWeight: FontWeight.bold,
                 ),
                ),
                const SizedBox(width: 15),
                Container(
                  width: 45,
                  height: 45,
                  decoration: const
                  BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 16,
                  ),
                )
              ],
            )
          ],
        ),
      ),),
    );
  }
}
