import '../../../core/api/dio_client.dart';
import '../dto/create_category.dto.dart';
import '../model/category.dart';

class CategoryService {
  final _dio = DioClient.dio;

  Future<List<Category>> getCategories() async {
    final response = await _dio.get('/categories');

    final List<dynamic> data = response.data['data']['categories'];

    return data.map((item) => Category.fromJson(item)).toList();
  }

  Future<void> createCategory(CreateCategoryDto dto) async {
    await _dio.post('/categories', data: dto.toJson());
  }

  Future<void> deleteCategory(String id) async {
    await _dio.delete('/categories/$id');
  }
}
