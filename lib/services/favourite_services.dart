import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/products.dart';

import '../sample_data/favourite_model.dart';

class FavouriteServices {

  static final Box<FavouriteModel>favoriteBox=
      Hive.box<FavouriteModel>('favourite');

  static Future<void> add(Product product) async {
    bool exists = favoriteBox.values.any(
        (item) => item.product.id==product.id,
    );

    if(!exists){
      await favoriteBox.add(
        FavouriteModel(product: product),
      );
    }
  }
  static Future<void> remove(Product product) async{

    final key = favoriteBox.keys.firstWhere(
        (key)=>
            favoriteBox.get(key)!.product.id==
        product.id,
    );
  }
}