import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce/view/home/data/category_model.dart';
import 'package:e_commerce/view/home/data/product_model.dart';
import 'package:e_commerce/view/home/logic/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  List<CategoryModel> categories = []; // زي ما هي
  List<ProductModel> products = []; // كل المنتجات

  // ===== Categories ثابتة / افتراضية
  void loadDefaultCategories(List<CategoryModel> defaultCategories) {
    categories = defaultCategories;
  }

  // ===== All Products من API
  Future<void> getAllProducts() async {
    emit(HomeLoading());
    try {
      final response = await Dio().get(
        'https://dummyjson.com/products?limit=100', // كل المنتجات أو حسب الحاجة
      );

      final List<dynamic> data = response.data['products'];
      products = data.map((json) => ProductModel.fromJson(json)).toList();

      emit(HomeSuccess());
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
