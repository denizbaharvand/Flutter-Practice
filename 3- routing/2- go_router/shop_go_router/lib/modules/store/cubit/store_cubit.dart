import 'package:bloc/bloc.dart';
import '/domains/store/models/category.dart';
import '/domains/store/models/product.dart';
import '/domains/store/store_repository.dart';

part 'store_state.dart';

class StoreCubit extends Cubit<StoreState> {
  //
  final StoreRepository storeRepo;

  final int? intialProductId;//queryparam

  StoreCubit({
    required this.storeRepo,
    this.intialProductId,
    }) : super(StoreState.init()) {
    onInit();
  }

  Future<void> onInit() async {
    emit(state.copyWith(loading: true));
    final productRes = await storeRepo.getProducts();
    final categoriesRes = await storeRepo.getCategories();
    Product? intialProduct;
     if(intialProductId != null){
        intialProduct = await storeRepo.getProduct(id: intialProductId!);
     }
    emit(
      state.copyWith(
        loading: false,
        products: productRes,
        categories: categoriesRes,
        intialProduct: intialProduct,
      ),
    );
  }
}
