import 'package:hive/hive.dart';
import 'package:ui_app/sample_data/products.dart';


part 'favourite_model.g.dart';

@HiveType(typeId:2)
class FavouriteModel {
  @HiveField(0)
  final Product product;
  FavouriteModel({
    required this.product,
});
}