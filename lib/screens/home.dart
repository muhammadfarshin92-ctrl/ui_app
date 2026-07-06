import 'package:flutter/material.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/screens/details.dart';
import 'package:ui_app/services/favourite_services.dart';
import 'package:ui_app/widgets/custom_catogary_title.dart';

class Home extends StatefulWidget {
   Home({super.key});



  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  List categories = [ "all","T shirts","jackets","joggers"];
  List colors = [0xffe05353,0xffe05353,0xffe05353,0xffe05353];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 10,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage("assets/image/images.jpg"),
            ),
            Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Akmal"),
                Text("akm@gmail.com")
              ],
            )
          ],
        ),
        actions: [CircleAvatar(
          backgroundColor: Colors.black12,
          child: Icon(Icons.notifications_none_outlined,size: 30,),


        ),
        SizedBox(width: 20,)
        ],

      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(20),
        child: Column(
          spacing: 20,
            children: [
              Row(
                spacing: 5,
            children: [

              Expanded(child: TextField(
            decoration: InputDecoration(
            border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5)
        ),
              hintText: "Search",
              prefixIcon: IconButton(onPressed: (){},icon: Icon(Icons.search)),
        ),
        )),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0xffe05353),
                ),
                child: Icon(Icons.filter_alt_off_rounded,color: Colors.black,),
              )
          ],
        ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Color(0xfff79292),
                ),
                child: Row(
                  spacing: 100,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 7,
                      children: [
                        Text("special offer",style: TextStyle(fontWeight:FontWeight.bold)),
                        Text("sales", style: TextStyle(fontWeight:FontWeight.bold,fontSize: 15)),
                        Text("save 50 % off",style: TextStyle(fontWeight: FontWeight.bold)),
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Color(0xffe05353),
                          ),
                          child: Text("GET OFFER", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        )
                      ],
                    ),
                    ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image(image:AssetImage("assets/image/sneakers.jpg") , height: 110,))
                  ],
                ),
              ),
              SizedBox(
                height: 35,
                  child: ListView.builder(
                  itemCount: categories.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index){
                    return CustomCatogaryTitle(color:colors[index], titleText: categories[index]);
                  }
                  ),

              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(
                    "Popular Products",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  TextButton(onPressed: (){}, child: Text("see all"))



                ],
              ),
              GridView.builder(
                shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 5,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,

                  mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                    mainAxisExtent: 300
                  ),
                  itemBuilder: (context, index){
                    return


                     InkWell(
                       onTap: (){
                         Navigator.push(context, MaterialPageRoute(builder: (context) => Details(product: products[index],)));
                       },
                       child: Container(
                        width: 170,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Align(
                              alignment: Alignment.topRight,
                              child: IconButton(onPressed: () async{

                                setState(() {
                                  products[index].isFavorite = !products[index].isFavorite;});
                                  if (products[index].isFavorite){
                                    await FavouriteServices.add(products[index]);
                                    favouriteProducts.add(products[index]);
                                  } else{
                                    await FavouriteServices.remove(products[index]);
                                    favouriteProducts.remove(products[index]);
                                  }

                              },
                              icon: Icon(Icons.favorite, color: products[index].isFavorite ?
                              Colors.red : Colors.grey),
                              ),

                            ),

                            Center(
                              child: Image.asset(
                                products[index].image,
                                height: 150,
                              ),
                            ),

                            Text(
                              products[index].brand,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              products[index].name,
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),

                            Text(
                              products[index].price.toString(),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                                           ),
                     );
                  })
            ]
        )
        ),
      )
    );





            // Row(
            //   spacing: 10,
            //   children: [
            //     CustomCatogaryTitle(color:0xffe05353 , titleText: "all"),
            //     CustomCatogaryTitle(color: 0xffe05353, titleText: "T shirts"),
            //     CustomCatogaryTitle(color: 0xffe05353, titleText: "jackets"),
            //     CustomCatogaryTitle(color: 0xffe05353, titleText: "joggers"),
            //
            //
            //   ],
            // )
          }
}


