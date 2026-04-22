import 'package:isar_community/isar.dart';
import 'package:nero/core/models/category.dart';
import 'package:nero/core/services/isar_service.dart';
import 'package:nero/core/utils/exceptions.dart';
import 'package:nero/features/transactions/domain/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository{
  final IsarService _isarService;
  CategoryRepositoryImpl(this._isarService);

  @override
  Future<List<Category>> getAllCategory() {
    try {
      return _isarService.readAll<Category>();
    } on IsarError catch (_) {
      throw RepositoryException("Ops, ocorreu um erro na leitura dos dados!");
    } catch (e) {
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }

  @override
  Future<Category?> getCategoryById(int id) {
    try {
      return _isarService.readById<Category>(id);
    } on IsarError catch (_) {
      throw RepositoryException("Ops, ocorreu um erro na leitura dos dados!");
    } catch (e) {
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }

  @override
  Future<int> saveCategory(Category category) {
    try {
      return _isarService.save<Category>(category);
    } on IsarError catch (_) {
      throw RepositoryException("Ops, ocorreu um erro na escrita dos dados!");
    } catch (e) {
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }

  @override
  Future<bool> deleteCategory(int id) {
    try {
      return _isarService.delete<Category>(id);
    } on IsarError catch (_) {
      throw RepositoryException("Ops, ocorreu um erro na escrita dos dados!");
    } catch (e) {
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }
}