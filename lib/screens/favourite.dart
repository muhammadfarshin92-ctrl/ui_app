import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:ui_app/sample_data/favourite_model.dart';
import 'package:ui_app/sample_data/products.dart';
import 'package:ui_app/services/favourite_services.dart';

class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favourites")),

      body: ValueListenableBuilder<Box<FavouriteModel>>(
        valueListenable: FavouriteServices.favoriteBox.listenable(),
        builder: (context, box, child) {
          final items = box.values.toList();
          if (items.isEmpty) {
            return const Center(child: Text("Fvourite empty"));
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: favouriteProducts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                  mainAxisExtent: 500,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    width: 170,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          child: Image(
                            image: AssetImage(favouriteProducts[index].image),
                            fit: BoxFit.cover,
                          ),
                        ),

                        Text(
                          items[index].product.brand,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          items[index].product.name,
                          style: TextStyle(color: Colors.grey),
                        ),

                        Row(
                          children: [
                            Text(
                              items[index].product.price.toString(),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () async {
                                setState(() {
                                  favouriteProducts[index].isFavorite =
                                      !favouriteProducts[index].isFavorite;
                                  if (favouriteProducts[index].isFavorite) {
                                    favouriteProducts.add(
                                      favouriteProducts[index],
                                    );
                                  } else {
                                    favouriteProducts.remove(
                                      favouriteProducts[index],
                                    );
                                  }
                                });
                              },
                              icon: Icon(
                                Icons.favorite,
                                color: favouriteProducts[index].isFavorite
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
