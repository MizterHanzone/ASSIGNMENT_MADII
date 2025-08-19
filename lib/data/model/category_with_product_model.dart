import 'product_model.dart';

class CategoryWithProducts {
  final String categoryName;
  final List<ProductModel> products;

  CategoryWithProducts({
    required this.categoryName,
    required this.products,
  });
}
