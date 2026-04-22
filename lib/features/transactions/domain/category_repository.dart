import 'package:nero/core/models/category.dart';
abstract class CategoryRepository {
  Future<List<Category>> getAllCategory();
  Future<Category?> getCategoryById(int id);
  Future<int> saveCategory(Category transaction);
  Future<bool> deleteCategory(int id);
}