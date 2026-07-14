import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project4/core/utils/service_locator.dart';
import 'package:project4/feature/home/data/repos/home_repo.dart';
import 'package:project4/feature/home/presentation/cubit/products_state.dart';

class ProductSCubit extends Cubit<ProductsState> {
  ProductSCubit() : super(ProductsInitialState());

  Future<void> getAllProducts() async {
    emit(ProductsLoadingState());

    final result = await locator<HomeRepo>().getAllProducts();

    result.fold(
      (error) => emit(ProductsFailureState(error)),
      (products) => emit(ProductsSuccessState(products)),
    );
  }
}